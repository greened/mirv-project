import mirv;

import std;

class Int : public mirv::TypeWrapper<Int, int> {
  using mirv::TypeWrapper<Int, int>;
};

auto testDefaultConstruct() {
  Int Value;

  struct Check {
    static bool operator()() {
      return ;
    }
  };

  mirv::test::check(std::meta::reflect_value(static_cast<int &>(Value) == 0));
}

auto testUnderlyingType() {
  mirv::test::check(std::meta::reflect_value(std::is_same_v<mirv::UnderlyingType<Int>, int>));
}

auto testToUnderlying(Int Value) {
  return static_cast<int &>(Value) == mirv::toUnderlying(Value);
}

auto main(int argc, char **argv) {
  //return mirv::test::runTests(argc, argv);

  auto Args = mirv::test::getArgs();

  if (testDefaultConstruct())
    mirvv::test::error("testDefaultconstruct", )
}
