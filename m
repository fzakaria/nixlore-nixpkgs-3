From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: closure-size: massive freecad link failure
Date: Wed, 20 Jan 2016 00:35:42 +0000
Message-ID: <12490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12490
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[ 33%] Linking CXX executable ../../bin/FreeCAD
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_program_options.so: undefined reference to `std::__cxx11::basic_string<wchar_t, std::char_traits<wchar_t>, std::allocator<wchar_t> >::compare(wchar_t const*) const@GLIBCXX_3.4.21'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_program_options.so: undefined reference to `vtable for std::__cxx11::basic_stringbuf<char, std::char_traits<char>, std::allocator<char> >@GLIBCXX_3.4.21'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_program_options.so: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::find(char const*, unsigned long, unsigned long) const@GLIBCXX_3.4.21'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_program_options.so: undefined reference to `std::__cxx11::basic_string<wchar_t, std::char_traits<wchar_t>, std::allocator<wchar_t> >::_M_mutate(unsigned long, unsigned long, wchar_t const*, unsigned long)@GLIBCXX_3.4.21'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_program_options.so: undefined reference to `std::__cxx11::basic_string<wchar_t, std::char_traits<wchar_t>, std::allocator<wchar_t> >::_M_create(unsigned long&, unsigned long)@GLIBCXX_3.4.21'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_filesystem.so: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::~basic_string()@GLIBCXX_3.4.21'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_program_options.so: undefined reference to `std::__cxx11::basic_string<wchar_t, std::char_traits<wchar_t>, std::allocator<wchar_t> >::_M_assign(std::__cxx11::basic_string<wchar_t, std::char_traits<wchar_t>, std::allocator<wchar_t> > const&)@GLIBCXX_3.4.21'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_filesystem.so: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_erase(unsigned long, unsigned long)@GLIBCXX_3.4.21'
../../lib/libFreeCADApp.so: undefined reference to `boost::program_options::detail::cmdline::cmdline(std::vector<std::string, std::allocator<std::string> > const&)'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_filesystem.so: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_replace_aux(unsigned long, unsigned long, unsigned long, char)@GLIBCXX_3.4.21'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_regex.so: undefined reference to `std::__cxx11::numpunct<wchar_t> const& std::use_facet<std::__cxx11::numpunct<wchar_t> >(std::locale const&)@GLIBCXX_3.4.21'
../../lib/libFreeCADApp.so: undefined reference to `boost::match_results<__gnu_cxx::__normal_iterator<char const*, std::string>, std::allocator<boost::sub_match<__gnu_cxx::__normal_iterator<char const*, std::string> > > >::maybe_assign(boost::match_results<__gnu_cxx::__normal_iterator<char const*, std::string>, std::allocator<boost::sub_match<__gnu_cxx::__normal_iterator<char const*, std::string> > > > const&)'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_program_options.so: undefined reference to `std::logic_error::logic_error(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@GLIBCXX_3.4.21'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_program_options.so: undefined reference to `std::__cxx11::basic_stringstream<char, std::char_traits<char>, std::allocator<char> >::~basic_stringstream()@GLIBCXX_3.4.21'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_filesystem.so: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::rfind(char, unsigned long) const@GLIBCXX_3.4.21'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_filesystem.so: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_append(char const*, unsigned long)@GLIBCXX_3.4.21'
../../lib/libFreeCADApp.so: undefined reference to `boost::program_options::detail::cmdline::set_additional_parser(boost::function1<std::pair<std::string, std::string>, std::string const&>)'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_regex.so: undefined reference to `std::__cxx11::basic_string<wchar_t, std::char_traits<wchar_t>, std::allocator<wchar_t> >::_M_replace_aux(unsigned long, unsigned long, unsigned long, wchar_t)@GLIBCXX_3.4.21'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_filesystem.so: undefined reference to `std::__cxx11::basic_string<wchar_t, std::char_traits<wchar_t>, std::allocator<wchar_t> >::_M_replace(unsigned long, unsigned long, wchar_t const*, unsigned long)@GLIBCXX_3.4.21'
/nix/store/7ql1p0i6bw5yqdxv2wha9fgf72magafn-coin3d-3.1.3/lib/libCoin.so: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::compare(unsigned long, unsigned long, char const*) const@GLIBCXX_3.4.21'
../../lib/libFreeCADApp.so: undefined reference to `boost::program_options::validation_error::get_template(boost::program_options::validation_error::kind_t)'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_program_options.so: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::reserve(unsigned long)@GLIBCXX_3.4.21'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_program_options.so: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::resize(unsigned long, char)@GLIBCXX_3.4.21'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_program_options.so: undefined reference to `vtable for std::__cxx11::basic_stringstream<char, std::char_traits<char>, std::allocator<char> >@GLIBCXX_3.4.21'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_filesystem.so: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::find(char, unsigned long) const@GLIBCXX_3.4.21'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_filesystem.so: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_mutate(unsigned long, unsigned long, char const*, unsigned long)@GLIBCXX_3.4.21'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_filesystem.so: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::find_last_of(char const*, unsigned long, unsigned long) const@GLIBCXX_3.4.21'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_regex.so: undefined reference to `bool std::has_facet<std::__cxx11::messages<char> >(std::locale const&)@GLIBCXX_3.4.21'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_filesystem.so: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_replace(unsigned long, unsigned long, char const*, unsigned long)@GLIBCXX_3.4.21'
/nix/store/7ql1p0i6bw5yqdxv2wha9fgf72magafn-coin3d-3.1.3/lib/libCoin.so: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::find_first_of(char const*, unsigned long, unsigned long) const@GLIBCXX_3.4.21'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_thread.so: undefined reference to `std::__cxx11::basic_ostringstream<char, std::char_traits<char>, std::allocator<char> >::~basic_ostringstream()@GLIBCXX_3.4.21'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_regex.so: undefined reference to `std::__cxx11::basic_string<wchar_t, std::char_traits<wchar_t>, std::allocator<wchar_t> >::compare(std::__cxx11::basic_string<wchar_t, std::char_traits<wchar_t>, std::allocator<wchar_t> > const&) const@GLIBCXX_3.4.21'
../../lib/libFreeCADApp.so: undefined reference to `boost::program_options::abstract_variables_map::operator[](std::string const&) const'
../../lib/libFreeCADApp.so: undefined reference to `boost::program_options::error_with_option_name::substitute_placeholders(std::string const&) const'
../../lib/libFreeCADApp.so: undefined reference to `boost::program_options::value_semantic_codecvt_helper<char>::parse(boost::any&, std::vector<std::string, std::allocator<std::string> > const&, bool) const'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_thread.so: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::swap(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >&)@GLIBCXX_3.4.21'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_program_options.so: undefined reference to `std::basic_istream<char, std::char_traits<char> >& std::getline<char, std::char_traits<char>, std::allocator<char> >(std::basic_istream<char, std::char_traits<char> >&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >&, char)@GLIBCXX_3.4.21'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_regex.so: undefined reference to `std::__cxx11::basic_stringbuf<char, std::char_traits<char>, std::allocator<char> >::str() const@GLIBCXX_3.4.21'
/nix/store/7ql1p0i6bw5yqdxv2wha9fgf72magafn-coin3d-3.1.3/lib/libCoin.so: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::find_first_not_of(char const*, unsigned long, unsigned long) const@GLIBCXX_3.4.21'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_program_options.so: undefined reference to `VTT for std::__cxx11::basic_stringstream<char, std::char_traits<char>, std::allocator<char> >@GLIBCXX_3.4.21'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_regex.so: undefined reference to `std::__cxx11::collate<char> const& std::use_facet<std::__cxx11::collate<char> >(std::locale const&)@GLIBCXX_3.4.21'
/nix/store/s2wh56ix7nqvjvfwqdkxdmkgnzm6lcih-python2.7-pyside-shiboken-1.2.4/lib/libshiboken-python2.7.so: undefined reference to `std::tr1::hash<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >::operator()(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >) const@GLIBCXX_3.4.21'
../../lib/libFreeCADApp.so: undefined reference to `boost::program_options::invalid_option_value::invalid_option_value(std::string const&)'
/nix/store/7ql1p0i6bw5yqdxv2wha9fgf72magafn-coin3d-3.1.3/lib/libCoin.so: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_assign(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@GLIBCXX_3.4.21'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_program_options.so: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::find_last_not_of(char const*, unsigned long, unsigned long) const@GLIBCXX_3.4.21'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_program_options.so: undefined reference to `std::runtime_error::runtime_error(std::runtime_error const&)@GLIBCXX_3.4.21'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_regex.so: undefined reference to `std::__cxx11::basic_stringstream<char, std::char_traits<char>, std::allocator<char> >::basic_stringstream(std::_Ios_Openmode)@GLIBCXX_3.4.21'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_regex.so: undefined reference to `std::__cxx11::messages<wchar_t> const& std::use_facet<std::__cxx11::messages<wchar_t> >(std::locale const&)@GLIBCXX_3.4.21'
/nix/store/7ql1p0i6bw5yqdxv2wha9fgf72magafn-coin3d-3.1.3/lib/libCoin.so: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::compare(char const*) const@GLIBCXX_3.4.21'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_regex.so: undefined reference to `std::runtime_error::runtime_error(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@GLIBCXX_3.4.21'
../../lib/libFreeCADApp.so: undefined reference to `boost::program_options::arg'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_thread.so: undefined reference to `vtable for std::__cxx11::basic_ostringstream<char, std::char_traits<char>, std::allocator<char> >@GLIBCXX_3.4.21'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_program_options.so: undefined reference to `std::basic_istream<wchar_t, std::char_traits<wchar_t> >& std::getline<wchar_t, std::char_traits<wchar_t>, std::allocator<wchar_t> >(std::basic_istream<wchar_t, std::char_traits<wchar_t> >&, std::__cxx11::basic_string<wchar_t, std::char_traits<wchar_t>, std::allocator<wchar_t> >&, wchar_t)@GLIBCXX_3.4.21'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_regex.so: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_construct(unsigned long, char)@GLIBCXX_3.4.21'
../../lib/libFreeCADApp.so: undefined reference to `boost::program_options::options_description::options_description(std::string const&, unsigned int, unsigned int)'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_program_options.so: undefined reference to `std::logic_error::logic_error(std::logic_error const&)@GLIBCXX_3.4.21'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_regex.so: undefined reference to `std::invalid_argument::invalid_argument(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@GLIBCXX_3.4.21'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_regex.so: undefined reference to `std::__cxx11::numpunct<char> const& std::use_facet<std::__cxx11::numpunct<char> >(std::locale const&)@GLIBCXX_3.4.21'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_regex.so: undefined reference to `std::__cxx11::collate<wchar_t> const& std::use_facet<std::__cxx11::collate<wchar_t> >(std::locale const&)@GLIBCXX_3.4.21'
../../lib/libFreeCADApp.so: undefined reference to `boost::re_detail::perl_matcher<__gnu_cxx::__normal_iterator<char const*, std::string>, std::allocator<boost::sub_match<__gnu_cxx::__normal_iterator<char const*, std::string> > >, boost::regex_traits<char, boost::cpp_regex_traits<char> > >::construct_init(boost::basic_regex<char, boost::regex_traits<char, boost::cpp_regex_traits<char> > > const&, boost::regex_constants::_match_flags)'
../../lib/libFreeCADApp.so: undefined reference to `boost::program_options::validate(boost::any&, std::vector<std::string, std::allocator<std::string> > const&, std::string*, int)'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_regex.so: undefined reference to `std::__cxx11::basic_string<wchar_t, std::char_traits<wchar_t>, std::allocator<wchar_t> >::_M_erase(unsigned long, unsigned long)@GLIBCXX_3.4.21'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_filesystem.so: undefined reference to `std::runtime_error::runtime_error(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@GLIBCXX_3.4.21'
../../lib/libFreeCADApp.so: undefined reference to `boost::program_options::to_internal(std::string const&)'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_regex.so: undefined reference to `bool std::has_facet<std::__cxx11::messages<wchar_t> >(std::locale const&)@GLIBCXX_3.4.21'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_thread.so: undefined reference to `VTT for std::__cxx11::basic_ostringstream<char, std::char_traits<char>, std::allocator<char> >@GLIBCXX_3.4.21'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_regex.so: undefined reference to `std::__cxx11::messages<char> const& std::use_facet<std::__cxx11::messages<char> >(std::locale const&)@GLIBCXX_3.4.21'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_regex.so: undefined reference to `std::__cxx11::basic_string<wchar_t, std::char_traits<wchar_t>, std::allocator<wchar_t> >::_M_construct(unsigned long, wchar_t)@GLIBCXX_3.4.21'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_regex.so: undefined reference to `std::out_of_range::out_of_range(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@GLIBCXX_3.4.21'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_program_options.so: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::compare(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&) const@GLIBCXX_3.4.21'
/nix/store/7ql1p0i6bw5yqdxv2wha9fgf72magafn-coin3d-3.1.3/lib/libCoin.so: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_create(unsigned long&, unsigned long)@GLIBCXX_3.4.21'
../../lib/libFreeCADApp.so: undefined reference to `boost::program_options::error_with_option_name::error_with_option_name(std::string const&, std::string const&, std::string const&, int)'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_program_options.so: undefined reference to `std::logic_error::logic_error(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@GLIBCXX_3.4.21'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_program_options.so: undefined reference to `std::__cxx11::basic_string<wchar_t, std::char_traits<wchar_t>, std::allocator<wchar_t> >::~basic_string()@GLIBCXX_3.4.21'
/nix/store/7ll4ph9y8wwc8fbhf4hc32w9j7vdja7b-boost-1.55.0-lib/lib/libboost_regex.so: undefined reference to `std::overflow_error::overflow_error(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@GLIBCXX_3.4.21'
collect2: error: ld returned 1 exit status
src/Main/CMakeFiles/FreeCADMain.dir/build.make:118: recipe for target 'bin/FreeCAD' failed
make[2]: *** [bin/FreeCAD] Error 1
CMakeFiles/Makefile2:886: recipe for target 'src/Main/CMakeFiles/FreeCADMain.dir/all' failed
make[1]: *** [src/Main/CMakeFiles/FreeCADMain.dir/all] Error 2
Makefile:127: recipe for target 'all' failed
make: *** [all] Error 2
builder for ‘/nix/store/a54p5w8p7p9j7cny3gz780q7cjjfskgb-freecad-0.15.drv’ failed with exit code 2
error: build of ‘/nix/store/a54p5w8p7p9j7cny3gz780q7cjjfskgb-freecad-0.15.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12490
