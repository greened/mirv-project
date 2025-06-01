//--------------------------------------------------------------------*-C++-*-//
//                                                                            //
// MIRV Compiler                                                              //
//                                                                            //
//----------------------------------------------------------------------------//
//
// Copyright 2025 David A. Greene
//
//----------------------------------------------------------------------------//
//
// This file is part of the MIRV compiler.
//
// The MIRV compiler is free software: you can redistribute it and/or modify it
// under the terms of the GNU Affero General Public License as published by the
// Free Software Foundation, either version 3 of the License, or (at your
// option) any later version.
//
// The MIRV compiler is distributed in the hope that it will be useful, but
// WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
// FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more
// details.
//
// You should have received a copy of the GNU Affero General Public License
// along with the MIRV compiler. If not, see <https://www.gnu.org/licenses/>.
//
//----------------------------------------------------------------------------//

import std;

int foo(int a, int b) {
  static std::array ParamDocs{
    std::tuple<std::string_view>{
      "a", "Parameter a"
    },
    std::tuple<std::string_view>{
      "b", "Parameter b"
    }
  };

  return 0;
}
