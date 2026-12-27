
# Library features

Grouped by headers

## `config.hpp`

Feature macros:

- `METACPP_MODERN_INTEGRAL_CONSTANT`: uses an `auto` template parameter to implement `IntegralConstant`
- `METACPP_USE_INVALID_VOID`: use `void` as the type returned by failed metafunctions instead of the default `Nonesuch`
- `METACPP_USE_INVALID_SIZE(size)`: use the size of a type pack as the value returned by metafunctions that should
  return a size value, when they fail, instead of the default `~0ULL`
- `METACPP_LONG_NAMESPACE`: choose `metacpp` as the namespace name instead of the default `meta` namespace name

## `base.hpp`

- `Nonesuch`: type returned by failed type metafunctions
- `SameAs`: check if two or more types are the same
- `TypePack`: wrapper around a type pack
- `Test`: test if a template can be istantiated, evaluating to `void`
- `NonVoid`: check if a type is not `void`
- `PackAt`: index into a type pack
- `PackHas`: check if a type pack contains a given type
- `IndexSequence`: compile-time list of `std::size_t` values
- `MakeIndexSequence`: helper to create an `IndexSequence` with growing values
- `IndexOf`: retrieve the index of a type in a type pack
- `IndecesOf`: retrieve a list of indeces of the occurrences of a type in a type pack
- `UniquePack`: check if all types in a type pack occur exactly once
- `UniqueInPack`: check if a given type occurs exactly once in a type pack
- `MakePackUnique`: remove all occurrences of types that are not unique in a pack, except the first one
- `Conditional`: metafunction evaluating to a type if a condition is `true` and to another if it is `false`
- `IntegralConstant`: compile-time constant of any integral type
- `BoolConstant`: alias for a `bool` `IntegralConstant`
- `True`: alias for a `true` `BoolConstant`
- `False`: alias for a `false` `BoolConstant`
- `SizeConstant`: alias for an `std::size_t` `IntegralConstant`
- `And`: check if one or more compile-time conditions are all `true`
- `Or`: check if at least one in multiple compile-time conditions is `true`
- `Xor`: check if exactly one among multiple compile-time conditions is `true`
- `Detector`:
- `Detected`:
- `DetectedOr`:
- `IsDetected`:

## `qualifiers.hpp`

- `AddConst`: add the `const` qualifier to a type
- `AddVolatile`: add the `volatile` qualifier to a type
- `AddCv`: add the `const` and `volatile` qualifiers to a type
- `AddRef`: make a given type an lvalue reference
- `AddRvalueRef`: make a given type an rvalue reference
- `AddCvRef`: add the `const` and `volatile` qualifiers to a type and make it an lvalue reference
- `AddPtr`: make a given type a pointer
- `AddConstPtr`: make a given type a `const` pointer
- `AddNoexcept`: make a given function type `noexcept`
- `AddLvalueQual`: make a given class method type lvalue-qualified
- `AddRvalueQual`: make a given class method type rvalue-qualified
- `AddConstQual`: make a given class method type const-qualified
- `Remove*`: removal equivalents of all of the above
- `Has*`: check equivalents of all of the above
- `Clear`: remove all attributes and qualifiers from a type
- `Cleared`: check if a type has no attributes and qualifiers
- `Add`: add multiple attributes or qualifiers to a type through a compile-time flag `enum`
- `Remove`: remove multiple attributes or qualifiers to a type through a compile-time flag `enum`
- `Has`: check if a type has all of the specified attributes or qualifiers through a compile-time flag `enum`
- `HasAny`: check if a type has at least one of the specified attributes or qualifiers through a compile-time flag `enum`
- `HasOne`: check if a type has exactly one of the specified attributes or qualifiers through a compile-time flag `enum`

## `traits.hpp`

<!-- type introspection helpers -->

## `concepts.hpp`

- `Integral`: check if a type is an integral type
- `Integer`: check if a type is an integer type, including character types
- `Signed`: check if an integer type is signed
- `Unsigned`: check if an integer type is unsigned
- `SameSizedInt`: evaluates to the signed integer type with the same size as a given type
- `SameSizedUint`: evaluates to the unsigned integer type with the same size as a given type
- `Enum`: check if a type is an `enum`
- `Underlying`: evaluates to the uinderlying type of an `enum`
- `FloatingPoint`: check if a type is a floating-point type
- `MakeSigned`: evaluates to the signed version of an integer type
- `MakeUnsigned`: evaluates to the unsigned version of an integer type
- `Char`: check if a type is a character type
- `Pointer`: check if a type is a pointer, including function pointers
- `Reference`: check if a type is a referece, including function references
- `LvalueRef`: check if a type is an lvalue reference, including function pointers
- `RvalueRef`: check if a type is an rvalue reference, including function pointers
- `Const`: check if a type is `const`
- `Volatile`: check if a type is `volatile`
- `Array`: check if a type is an array type, bounded or unbounded
- `BoundedArray`: check if a type is a bounded array type
- `UnboundedArray`: check if a type is an unbounded array type
- `Function`: check if a type is any kind of function type
- `Functor`: check if a type is a functor or callable, but not a regular function
- `FnPtr`: check if a type is a function pointer
- `FnRef`: check if a type is a function reference
- `FnNoexcept`: check if a function type is `noexcept`
- `MinSized`: evaluates to the type with the smallest size among the types in a pack
- `MaxSized`: evaluates to the type with the largest size among the types in a pack
- `MinAligned`: evaluates to the type with the smallest alignment among the types in a pack
- `MaxAligned`: evaluates to the type with the largest alignment among the types in a pack
- `CommonType`: evaluates to the type that all types in a pack can convert to
- `Decay`: evaluates to the decayed version of a given type
- `CanRepresentRange`: check if a type can represent the range of another one
- `CanRepresentIntRange`: check if an integer type can represent the range of another one
- `CanRepresentFloatRange`: check if a floating-point type can represent the range of another one
- `UnpaddedFloat`: check if a floating-point type is unpadded
- `IEEE754Float`: check if a floating-point type follows the IEEE 754 standard

## `lists.hpp`

- `TypedList`: a list of values all of the same type
- `UntypedList`: a list of values that can be of different types
- `TypeSet`: a unique list of types

## `math.hpp`

- `Fib`: fibonacci sequence
- `Fac`: factorials
- `Isqrt`: integer square root
- `Ipow`: integer powers
- `Bitsize`: retrieve the minimum number of bits required to represent a number
