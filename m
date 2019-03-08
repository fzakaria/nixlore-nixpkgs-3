From: "dustinlacewell" <dustinlacewell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mycli fails to install
Date: Fri, 08 Mar 2019 22:00:06 +0000
Message-ID: <57093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57093
X-GitHub-Login: dustinlacewell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`mycli` vs 1.19.0 fails to install in current unstable.

### Steps to reproduce
`nix-env -iA nixos.mycli`

## Technical details
```
nix-env -iA nixos.mycli                                                            ~/roboduels/formation/forms
installing 'mycli-1.19.0'
these derivations will be built:
  /nix/store/z0igkmpb9v0n3s15l1gl34vj2aqgj45d-mycli-1.19.0.drv
these paths will be fetched (1.24 MiB download, 4.99 MiB unpacked):
  /nix/store/0w0py9sa3912782fnir4qi3hwlbnaf0j-python3.7-configobj-5.0.6
  /nix/store/6kcqjy536xvcga8v587h1sxd1ijdkgn8-python3.7-mock-2.0.0
  /nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9
  /nix/store/7dlplcy5d2i7xsq1xfb6f864yl7x519f-python3.7-pycrypto-3.7.3
  /nix/store/83glni8a99pkal667qckk0ibb6rc0jca-python3.7-click-7.0
  /nix/store/8a0qfayf9b5n5bi4cr6zpkqaadbdmmn5-locale-1003.1-2008
  /nix/store/cwcy6w6qg4r51vd30xms2rgrqyzrqy64-python3.7-pbr-5.1.2
  /nix/store/fn1qm0jikx0wxabaajwrld4c8x913kna-python3.7-cli_helpers-1.1.0
  /nix/store/jpdbhsdsj8xk9hqvh07v5jn4zjhkx12q-python3.7-wcwidth-0.1.7
  /nix/store/l09pyj0r81nmmnawzpdhcalz9vfkyckp-python3.7-terminaltables-3.1.0
  /nix/store/lmr5zlb5cn88m6dbxy184bl4m4m3wjp1-python3.7-sqlparse-0.2.4
  /nix/store/m3prbvvcnpczknf1cs7nglzkbqhbixcv-python3.7-PyMySQL-0.9.3
  /nix/store/n7fhjxc6nyn5njmd6lxswq5bzf00pp1r-python3.7-funcsigs-1.0.2
  /nix/store/rpb6m3md3jb34kxh6ykx2qwlbcp6wjcs-python3.7-tabulate-0.8.3
  /nix/store/y3iv637i0k9ndxk635q2vm80qfilf3ax-mycli-1.19.0.tar.gz
copying path '/nix/store/y3iv637i0k9ndxk635q2vm80qfilf3ax-mycli-1.19.0.tar.gz' from 'https://cache.nixos.org'...
copying path '/nix/store/m3prbvvcnpczknf1cs7nglzkbqhbixcv-python3.7-PyMySQL-0.9.3' from 'https://cache.nixos.org'...
copying path '/nix/store/7dlplcy5d2i7xsq1xfb6f864yl7x519f-python3.7-pycrypto-3.7.3' from 'https://cache.nixos.org'...
copying path '/nix/store/lmr5zlb5cn88m6dbxy184bl4m4m3wjp1-python3.7-sqlparse-0.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/8a0qfayf9b5n5bi4cr6zpkqaadbdmmn5-locale-1003.1-2008' from 'https://cache.nixos.org'...
copying path '/nix/store/0w0py9sa3912782fnir4qi3hwlbnaf0j-python3.7-configobj-5.0.6' from 'https://cache.nixos.org'...
copying path '/nix/store/n7fhjxc6nyn5njmd6lxswq5bzf00pp1r-python3.7-funcsigs-1.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/cwcy6w6qg4r51vd30xms2rgrqyzrqy64-python3.7-pbr-5.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/rpb6m3md3jb34kxh6ykx2qwlbcp6wjcs-python3.7-tabulate-0.8.3' from 'https://cache.nixos.org'...
copying path '/nix/store/83glni8a99pkal667qckk0ibb6rc0jca-python3.7-click-7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/l09pyj0r81nmmnawzpdhcalz9vfkyckp-python3.7-terminaltables-3.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/6kcqjy536xvcga8v587h1sxd1ijdkgn8-python3.7-mock-2.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/jpdbhsdsj8xk9hqvh07v5jn4zjhkx12q-python3.7-wcwidth-0.1.7' from 'https://cache.nixos.org'...
copying path '/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/fn1qm0jikx0wxabaajwrld4c8x913kna-python3.7-cli_helpers-1.1.0' from 'https://cache.nixos.org'...
building '/nix/store/z0igkmpb9v0n3s15l1gl34vj2aqgj45d-mycli-1.19.0.drv'...
unpacking sources
unpacking source archive /nix/store/y3iv637i0k9ndxk635q2vm80qfilf3ax-mycli-1.19.0.tar.gz
source root is mycli-1.19.0
setting SOURCE_DATE_EPOCH to timestamp 1542558420 of file mycli-1.19.0/setup.cfg
patching sources
configuring
building
running bdist_wheel
running build
running build_py
creating build
creating build/lib
creating build/lib/mycli
copying mycli/key_bindings.py -> build/lib/mycli
copying mycli/config.py -> build/lib/mycli
copying mycli/sqlcompleter.py -> build/lib/mycli
copying mycli/compat.py -> build/lib/mycli
copying mycli/clistyle.py -> build/lib/mycli
copying mycli/magic.py -> build/lib/mycli
copying mycli/clibuffer.py -> build/lib/mycli
copying mycli/__init__.py -> build/lib/mycli
copying mycli/completion_refresher.py -> build/lib/mycli
copying mycli/main.py -> build/lib/mycli
copying mycli/lexer.py -> build/lib/mycli
copying mycli/encodingutils.py -> build/lib/mycli
copying mycli/clitoolbar.py -> build/lib/mycli
copying mycli/sqlexecute.py -> build/lib/mycli
creating build/lib/mycli/packages
copying mycli/packages/prompt_utils.py -> build/lib/mycli/packages
copying mycli/packages/parseutils.py -> build/lib/mycli/packages
copying mycli/packages/__init__.py -> build/lib/mycli/packages
copying mycli/packages/filepaths.py -> build/lib/mycli/packages
copying mycli/packages/completion_engine.py -> build/lib/mycli/packages
creating build/lib/mycli/packages/special
copying mycli/packages/special/dbcommands.py -> build/lib/mycli/packages/special
copying mycli/packages/special/favoritequeries.py -> build/lib/mycli/packages/special
copying mycli/packages/special/utils.py -> build/lib/mycli/packages/special
copying mycli/packages/special/__init__.py -> build/lib/mycli/packages/special
copying mycli/packages/special/main.py -> build/lib/mycli/packages/special
copying mycli/packages/special/iocommands.py -> build/lib/mycli/packages/special
creating build/lib/mycli/packages/tabular_output
copying mycli/packages/tabular_output/sql_format.py -> build/lib/mycli/packages/tabular_output
copying mycli/packages/tabular_output/__init__.py -> build/lib/mycli/packages/tabular_output
copying mycli/myclirc -> build/lib/mycli
copying mycli/AUTHORS -> build/lib/mycli
copying mycli/SPONSORS -> build/lib/mycli
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/mycli
copying build/lib/mycli/key_bindings.py -> build/bdist.linux-x86_64/wheel/mycli
copying build/lib/mycli/config.py -> build/bdist.linux-x86_64/wheel/mycli
copying build/lib/mycli/sqlcompleter.py -> build/bdist.linux-x86_64/wheel/mycli
copying build/lib/mycli/compat.py -> build/bdist.linux-x86_64/wheel/mycli
copying build/lib/mycli/clistyle.py -> build/bdist.linux-x86_64/wheel/mycli
copying build/lib/mycli/magic.py -> build/bdist.linux-x86_64/wheel/mycli
copying build/lib/mycli/clibuffer.py -> build/bdist.linux-x86_64/wheel/mycli
copying build/lib/mycli/__init__.py -> build/bdist.linux-x86_64/wheel/mycli
copying build/lib/mycli/completion_refresher.py -> build/bdist.linux-x86_64/wheel/mycli
copying build/lib/mycli/main.py -> build/bdist.linux-x86_64/wheel/mycli
copying build/lib/mycli/lexer.py -> build/bdist.linux-x86_64/wheel/mycli
copying build/lib/mycli/encodingutils.py -> build/bdist.linux-x86_64/wheel/mycli
copying build/lib/mycli/clitoolbar.py -> build/bdist.linux-x86_64/wheel/mycli
copying build/lib/mycli/sqlexecute.py -> build/bdist.linux-x86_64/wheel/mycli
creating build/bdist.linux-x86_64/wheel/mycli/packages
copying build/lib/mycli/packages/prompt_utils.py -> build/bdist.linux-x86_64/wheel/mycli/packages
copying build/lib/mycli/packages/parseutils.py -> build/bdist.linux-x86_64/wheel/mycli/packages
copying build/lib/mycli/packages/__init__.py -> build/bdist.linux-x86_64/wheel/mycli/packages
copying build/lib/mycli/packages/filepaths.py -> build/bdist.linux-x86_64/wheel/mycli/packages
copying build/lib/mycli/packages/completion_engine.py -> build/bdist.linux-x86_64/wheel/mycli/packages
creating build/bdist.linux-x86_64/wheel/mycli/packages/special
copying build/lib/mycli/packages/special/dbcommands.py -> build/bdist.linux-x86_64/wheel/mycli/packages/special
copying build/lib/mycli/packages/special/favoritequeries.py -> build/bdist.linux-x86_64/wheel/mycli/packages/special
copying build/lib/mycli/packages/special/utils.py -> build/bdist.linux-x86_64/wheel/mycli/packages/special
copying build/lib/mycli/packages/special/__init__.py -> build/bdist.linux-x86_64/wheel/mycli/packages/special
copying build/lib/mycli/packages/special/main.py -> build/bdist.linux-x86_64/wheel/mycli/packages/special
copying build/lib/mycli/packages/special/iocommands.py -> build/bdist.linux-x86_64/wheel/mycli/packages/special
creating build/bdist.linux-x86_64/wheel/mycli/packages/tabular_output
copying build/lib/mycli/packages/tabular_output/sql_format.py -> build/bdist.linux-x86_64/wheel/mycli/packages/tabular_output
copying build/lib/mycli/packages/tabular_output/__init__.py -> build/bdist.linux-x86_64/wheel/mycli/packages/tabular_output
copying build/lib/mycli/myclirc -> build/bdist.linux-x86_64/wheel/mycli
copying build/lib/mycli/AUTHORS -> build/bdist.linux-x86_64/wheel/mycli
copying build/lib/mycli/SPONSORS -> build/bdist.linux-x86_64/wheel/mycli
running install_egg_info
running egg_info
writing mycli.egg-info/PKG-INFO
writing dependency_links to mycli.egg-info/dependency_links.txt
writing entry points to mycli.egg-info/entry_points.txt
writing requirements to mycli.egg-info/requires.txt
writing top-level names to mycli.egg-info/top_level.txt
reading manifest file 'mycli.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no files found matching 'tasks.py'
writing manifest file 'mycli.egg-info/SOURCES.txt'
Copying mycli.egg-info to build/bdist.linux-x86_64/wheel/mycli-1.19.0-py3.7.egg-info
running install_scripts
adding license file "LICENSE.txt" (matched pattern "LICEN[CS]E*")
adding license file "AUTHORS.rst" (matched pattern "AUTHORS*")
creating build/bdist.linux-x86_64/wheel/mycli-1.19.0.dist-info/WHEEL
creating 'dist/mycli-1.19.0-py2.py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'mycli/AUTHORS'
adding 'mycli/SPONSORS'
adding 'mycli/__init__.py'
adding 'mycli/clibuffer.py'
adding 'mycli/clistyle.py'
adding 'mycli/clitoolbar.py'
adding 'mycli/compat.py'
adding 'mycli/completion_refresher.py'
adding 'mycli/config.py'
adding 'mycli/encodingutils.py'
adding 'mycli/key_bindings.py'
adding 'mycli/lexer.py'
adding 'mycli/magic.py'
adding 'mycli/main.py'
adding 'mycli/myclirc'
adding 'mycli/sqlcompleter.py'
adding 'mycli/sqlexecute.py'
adding 'mycli/packages/__init__.py'
adding 'mycli/packages/completion_engine.py'
adding 'mycli/packages/filepaths.py'
adding 'mycli/packages/parseutils.py'
adding 'mycli/packages/prompt_utils.py'
adding 'mycli/packages/special/__init__.py'
adding 'mycli/packages/special/dbcommands.py'
adding 'mycli/packages/special/favoritequeries.py'
adding 'mycli/packages/special/iocommands.py'
adding 'mycli/packages/special/main.py'
adding 'mycli/packages/special/utils.py'
adding 'mycli/packages/tabular_output/__init__.py'
adding 'mycli/packages/tabular_output/sql_format.py'
adding 'mycli-1.19.0.dist-info/AUTHORS.rst'
adding 'mycli-1.19.0.dist-info/LICENSE.txt'
adding 'mycli-1.19.0.dist-info/METADATA'
adding 'mycli-1.19.0.dist-info/WHEEL'
adding 'mycli-1.19.0.dist-info/entry_points.txt'
adding 'mycli-1.19.0.dist-info/top_level.txt'
adding 'mycli-1.19.0.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
installing
/build/mycli-1.19.0/dist /build/mycli-1.19.0
Processing ./mycli-1.19.0-py2.py3-none-any.whl
Requirement already satisfied: configobj>=5.0.5 in /nix/store/0w0py9sa3912782fnir4qi3hwlbnaf0j-python3.7-configobj-5.0.6/lib/python3.7/site-packages (from mycli==1.19.0) (5.0.6)
Requirement already satisfied: PyMySQL>=0.9.2 in /nix/store/m3prbvvcnpczknf1cs7nglzkbqhbixcv-python3.7-PyMySQL-0.9.3/lib/python3.7/site-packages (from mycli==1.19.0) (0.9.3)
Requirement already satisfied: Pygments>=1.6 in /nix/store/c99kxx56zni1bc3cv2w2cgzdg5054334-python3.7-Pygments-2.3.1/lib/python3.7/site-packages (from mycli==1.19.0) (2.3.1)
Requirement already satisfied: cli-helpers[styles]>=1.0.1 in /nix/store/fn1qm0jikx0wxabaajwrld4c8x913kna-python3.7-cli_helpers-1.1.0/lib/python3.7/site-packages (from mycli==1.19.0) (1.1.0)
Requirement already satisfied: sqlparse<0.3.0,>=0.2.2 in /nix/store/lmr5zlb5cn88m6dbxy184bl4m4m3wjp1-python3.7-sqlparse-0.2.4/lib/python3.7/site-packages (from mycli==1.19.0) (0.2.4)
Requirement already satisfied: prompt-toolkit>=2.0.6 in /nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages (from mycli==1.19.0) (2.0.9)
Requirement already satisfied: click>=4.1 in /nix/store/83glni8a99pkal667qckk0ibb6rc0jca-python3.7-click-7.0/lib/python3.7/site-packages (from mycli==1.19.0) (7.0)
Requirement already satisfied: cryptography>=1.0.0 in /nix/store/b11xm5gvhrdnx76fi7ph1k07a133qz29-python3.7-cryptography-2.5/lib/python3.7/site-packages (from mycli==1.19.0) (2.5)
Requirement already satisfied: six in /nix/store/7xmnp58nskq5im960xdbw5x7461wssm3-python3.7-six-1.12.0/lib/python3.7/site-packages (from configobj>=5.0.5->mycli==1.19.0) (1.12.0)
Requirement already satisfied: tabulate[widechars]>=0.8.2 in /nix/store/rpb6m3md3jb34kxh6ykx2qwlbcp6wjcs-python3.7-tabulate-0.8.3/lib/python3.7/site-packages (from cli-helpers[styles]>=1.0.1->mycli==1.19.0) (0.8.3)
Requirement already satisfied: terminaltables>=3.0.0 in /nix/store/l09pyj0r81nmmnawzpdhcalz9vfkyckp-python3.7-terminaltables-3.1.0/lib/python3.7/site-packages (from cli-helpers[styles]>=1.0.1->mycli==1.19.0) (3.1.0)
Requirement already satisfied: wcwidth in /nix/store/jpdbhsdsj8xk9hqvh07v5jn4zjhkx12q-python3.7-wcwidth-0.1.7/lib/python3.7/site-packages (from prompt-toolkit>=2.0.6->mycli==1.19.0) (0.1.7)
Requirement already satisfied: asn1crypto>=0.21.0 in /nix/store/hl78qs2ziasikqq6lwhnn2misq1rngzk-python3.7-asn1crypto-0.24.0/lib/python3.7/site-packages (from cryptography>=1.0.0->mycli==1.19.0) (0.24.0)
Requirement already satisfied: cffi!=1.11.3,>=1.8 in /nix/store/p4l3x7hy6gwldhiya2svfig753mw14z3-python3.7-cffi-1.12.1/lib/python3.7/site-packages (from cryptography>=1.0.0->mycli==1.19.0) (1.12.1)
Requirement already satisfied: pycparser in /nix/store/2zs46xf1cf621bc6czrdhzc1yf7dffm8-python3.7-pycparser-2.19/lib/python3.7/site-packages (from cffi!=1.11.3,>=1.8->cryptography>=1.0.0->mycli==1.19.0) (2.19)
Installing collected packages: mycli
  The script mycli is installed in '/nix/store/2za74r0c2fkaih7liy5iy6nc77an2q5y-mycli-1.19.0/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed mycli-1.19.0
/build/mycli-1.19.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2za74r0c2fkaih7liy5iy6nc77an2q5y-mycli-1.19.0
strip is /nix/store/0y7jmqnj48ikjh37n3dl9kqw9hnn68nq-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2za74r0c2fkaih7liy5iy6nc77an2q5y-mycli-1.19.0/lib  /nix/store/2za74r0c2fkaih7liy5iy6nc77an2q5y-mycli-1.19.0/bin
patching script interpreter paths in /nix/store/2za74r0c2fkaih7liy5iy6nc77an2q5y-mycli-1.19.0
checking for references to /build/ in /nix/store/2za74r0c2fkaih7liy5iy6nc77an2q5y-mycli-1.19.0...
Rewriting #!/nix/store/gbwx5sc4w0i0ipnmsa0nsk88svs983vl-python3-3.7.2/bin/python3.7 to #!/nix/store/gbwx5sc4w0i0ipnmsa0nsk88svs983vl-python3-3.7.2
wrapping `/nix/store/2za74r0c2fkaih7liy5iy6nc77an2q5y-mycli-1.19.0/bin/mycli'...
running install tests
/nix/store/63karsgdg7fm3q0if4zfd7apbd8ac1ci-stdenv-linux/setup: line 1312: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8): No such file or directory
============================= test session starts ==============================
platform linux -- Python 3.7.2, pytest-4.2.1, py-1.7.0, pluggy-0.8.1
rootdir: /build/mycli-1.19.0, inifile: setup.cfg
collected 227 items / 21 skipped / 206 selected

test/test_clistyle.py ss                                                 [  0%]
test/test_completion_engine.py ......................................... [ 18%]
...................x..............................................       [ 48%]
test/test_completion_refresher.py ....                                   [ 49%]
test/test_config.py .......                                              [ 52%]
test/test_dbspecial.py ....                                              [ 54%]
test/test_main.py ssssss.......                                          [ 60%]
test/test_naive_completion.py FFFF                                       [ 62%]
test/test_parseutils.py .............X.........                          [ 72%]
test/test_prompt_utils.py .                                              [ 72%]
test/test_smart_completion_public_schema_only.py FFFFFFFFFFFFFFFFFFFFFF  [ 82%]
test/test_special_iocommands.py ......s...sssss                          [ 88%]
test/test_sqlexecute.py ssssssssssssssssssssssss                         [ 99%]
test/test_tabular_output.py s                                            [100%]

=================================== FAILURES ===================================
_________________________ test_empty_string_completion _________________________

completer = <mycli.sqlcompleter.SQLCompleter object at 0x7fffecb7f128>
complete_event = <Mock id='140737164868408'>

    def test_empty_string_completion(completer, complete_event):
        text = ''
        position = 0
        result = set(completer.get_completions(
            Document(text=text, cursor_position=position),
>           complete_event))

complete_event = <Mock id='140737164868408'>
completer  = <mycli.sqlcompleter.SQLCompleter object at 0x7fffecb7f128>
position   = 0
text       = ''

test/test_naive_completion.py:24:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='ACCESS', start_position=0, display=FormattedText([('', 'ACCESS')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='ACCESS', start_position=0, display=FormattedText([('', 'ACCESS')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
________________________ test_select_keyword_completion ________________________

completer = <mycli.sqlcompleter.SQLCompleter object at 0x7fffecb7f630>
complete_event = <Mock id='140737164866392'>

    def test_select_keyword_completion(completer, complete_event):
        text = 'SEL'
        position = len('SEL')
        result = set(completer.get_completions(
            Document(text=text, cursor_position=position),
>           complete_event))

complete_event = <Mock id='140737164866392'>
completer  = <mycli.sqlcompleter.SQLCompleter object at 0x7fffecb7f630>
position   = 3
text       = 'SEL'

test/test_naive_completion.py:33:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='SELECT', start_position=-3, display=FormattedText([('', 'SELECT')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='SELECT', start_position=-3, display=FormattedText([('', 'SELECT')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
________________________ test_function_name_completion _________________________

completer = <mycli.sqlcompleter.SQLCompleter object at 0x7fffecb75e10>
complete_event = <Mock id='140737164946456'>

    def test_function_name_completion(completer, complete_event):
        text = 'SELECT MA'
        position = len('SELECT MA')
        result = set(completer.get_completions(
            Document(text=text, cursor_position=position),
>           complete_event))

complete_event = <Mock id='140737164946456'>
completer  = <mycli.sqlcompleter.SQLCompleter object at 0x7fffecb75e10>
position   = 9
text       = 'SELECT MA'

test/test_naive_completion.py:42:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='MASTER', start_position=-2, display=FormattedText([('', 'MASTER')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='MASTER', start_position=-2, display=FormattedText([('', 'MASTER')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
_________________________ test_column_name_completion __________________________

completer = <mycli.sqlcompleter.SQLCompleter object at 0x7fffecbd0898>
complete_event = <Mock id='140737165198896'>

    def test_column_name_completion(completer, complete_event):
        text = 'SELECT  FROM users'
        position = len('SELECT ')
        result = set(completer.get_completions(
            Document(text=text, cursor_position=position),
>           complete_event))

complete_event = <Mock id='140737165198896'>
completer  = <mycli.sqlcompleter.SQLCompleter object at 0x7fffecbd0898>
position   = 7
text       = 'SELECT  FROM users'

test/test_naive_completion.py:53:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='ACCESS', start_position=0, display=FormattedText([('', 'ACCESS')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='ACCESS', start_position=0, display=FormattedText([('', 'ACCESS')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
_________________________ test_empty_string_completion _________________________

completer = <mycli.sqlcompleter.SQLCompleter object at 0x7fffecc01ba8>
complete_event = <Mock id='140737164486976'>

    def test_empty_string_completion(completer, complete_event):
        text = ''
        position = 0
        result = set(
            completer.get_completions(
                Document(text=text, cursor_position=position),
>               complete_event))

complete_event = <Mock id='140737164486976'>
completer  = <mycli.sqlcompleter.SQLCompleter object at 0x7fffecc01ba8>
position   = 0
text       = ''

test/test_smart_completion_public_schema_only.py:48:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='ACCESS', start_position=0, display=FormattedText([('', 'ACCESS')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='ACCESS', start_position=0, display=FormattedText([('', 'ACCESS')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
________________________ test_select_keyword_completion ________________________

completer = <mycli.sqlcompleter.SQLCompleter object at 0x7fffecb94358>
complete_event = <Mock id='140737165280872'>

    def test_select_keyword_completion(completer, complete_event):
        text = 'SEL'
        position = len('SEL')
        result = completer.get_completions(
            Document(text=text, cursor_position=position),
            complete_event)
>       assert set(result) == set([Completion(text='SELECT', start_position=-3)])

complete_event = <Mock id='140737165280872'>
completer  = <mycli.sqlcompleter.SQLCompleter object at 0x7fffecb94358>
position   = 3
result     = [Completion(text='SELECT', start_position=-3, display=FormattedText([('', 'SELECT')]))]
text       = 'SEL'

test/test_smart_completion_public_schema_only.py:58:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='SELECT', start_position=-3, display=FormattedText([('', 'SELECT')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='SELECT', start_position=-3, display=FormattedText([('', 'SELECT')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
____________________________ test_table_completion _____________________________

completer = <mycli.sqlcompleter.SQLCompleter object at 0x7fffecbbfd68>
complete_event = <Mock id='140737165129824'>

    def test_table_completion(completer, complete_event):
        text = 'SELECT * FROM '
        position = len(text)
        result = completer.get_completions(
            Document(text=text, cursor_position=position), complete_event)
>       assert set(result) == set([Completion(text='users', start_position=0),
                                   Completion(text='`select`', start_position=0),
                                   Completion(text='`réveillé`', start_position=0),
                                   Completion(text='orders', start_position=0)])

complete_event = <Mock id='140737165129824'>
completer  = <mycli.sqlcompleter.SQLCompleter object at 0x7fffecbbfd68>
position   = 14
result     = [Completion(text='`réveillé`', start_position=0, display=FormattedText([('', '`réveillé`')])), Completion(text='`selec...y=FormattedText([('', 'orders')])), Completion(text='users', start_position=0, display=FormattedText([('', 'users')]))]
text       = 'SELECT * FROM '

test/test_smart_completion_public_schema_only.py:66:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='`réveillé`', start_position=0, display=FormattedText([('', '`réveillé`')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='`réveillé`', start_position=0, display=FormattedText([('', '`réveillé`')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
________________________ test_function_name_completion _________________________

completer = <mycli.sqlcompleter.SQLCompleter object at 0x7fffecb757f0>
complete_event = <Mock id='140737165061312'>

    def test_function_name_completion(completer, complete_event):
        text = 'SELECT MA'
        position = len('SELECT MA')
        result = completer.get_completions(
            Document(text=text, cursor_position=position), complete_event)
>       assert set(result) == set([Completion(text='MAX', start_position=-2),
                                   Completion(text='MASTER', start_position=-2),
                                   ])

complete_event = <Mock id='140737165061312'>
completer  = <mycli.sqlcompleter.SQLCompleter object at 0x7fffecb757f0>
position   = 9
result     = [Completion(text='MAX', start_position=-2, display=FormattedText([('', 'MAX')])), Completion(text='MASTER', start_position=-2, display=FormattedText([('', 'MASTER')]))]
text       = 'SELECT MA'

test/test_smart_completion_public_schema_only.py:77:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='MAX', start_position=-2, display=FormattedText([('', 'MAX')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='MAX', start_position=-2, display=FormattedText([('', 'MAX')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
_________________________ test_suggested_column_names __________________________

completer = <mycli.sqlcompleter.SQLCompleter object at 0x7fffecb22320>
complete_event = <Mock id='140737164488320'>

    def test_suggested_column_names(completer, complete_event):
        """Suggest column and function names when selecting from table.

        :param completer:
        :param complete_event:
        :return:

        """
        text = 'SELECT  from users'
        position = len('SELECT ')
        result = set(completer.get_completions(
            Document(text=text, cursor_position=position),
>           complete_event))

complete_event = <Mock id='140737164488320'>
completer  = <mycli.sqlcompleter.SQLCompleter object at 0x7fffecb22320>
position   = 7
text       = 'SELECT  from users'

test/test_smart_completion_public_schema_only.py:94:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='*', start_position=0, display=FormattedText([('', '*')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='*', start_position=0, display=FormattedText([('', '*')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
___________________ test_suggested_column_names_in_function ____________________

completer = <mycli.sqlcompleter.SQLCompleter object at 0x7fffecbbf438>
complete_event = <Mock id='140737165128872'>

    def test_suggested_column_names_in_function(completer, complete_event):
        """Suggest column and function names when selecting multiple columns from
        table.

        :param completer:
        :param complete_event:
        :return:

        """
        text = 'SELECT MAX( from users'
        position = len('SELECT MAX(')
        result = completer.get_completions(
            Document(text=text, cursor_position=position),
            complete_event)
>       assert set(result) == set([
            Completion(text='*', start_position=0),
            Completion(text='id', start_position=0),
            Completion(text='email', start_position=0),
            Completion(text='first_name', start_position=0),
            Completion(text='last_name', start_position=0)])

complete_event = <Mock id='140737165128872'>
completer  = <mycli.sqlcompleter.SQLCompleter object at 0x7fffecbbf438>
position   = 11
result     = [Completion(text='*', start_position=0, display=FormattedText([('', '*')])), Completion(text='email', start_position=0...rmattedText([('', 'id')])), Completion(text='last_name', start_position=0, display=FormattedText([('', 'last_name')]))]
text       = 'SELECT MAX( from users'

test/test_smart_completion_public_schema_only.py:120:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='*', start_position=0, display=FormattedText([('', '*')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='*', start_position=0, display=FormattedText([('', '*')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
__________________ test_suggested_column_names_with_table_dot __________________

completer = <mycli.sqlcompleter.SQLCompleter object at 0x7fffecb686d8>
complete_event = <Mock id='140737164487144'>

    def test_suggested_column_names_with_table_dot(completer, complete_event):
        """Suggest column names on table name and dot.

        :param completer:
        :param complete_event:
        :return:

        """
        text = 'SELECT users. from users'
        position = len('SELECT users.')
        result = set(completer.get_completions(
            Document(text=text, cursor_position=position),
>           complete_event))

complete_event = <Mock id='140737164487144'>
completer  = <mycli.sqlcompleter.SQLCompleter object at 0x7fffecb686d8>
position   = 13
text       = 'SELECT users. from users'

test/test_smart_completion_public_schema_only.py:140:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='*', start_position=0, display=FormattedText([('', '*')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='*', start_position=0, display=FormattedText([('', '*')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
____________________ test_suggested_column_names_with_alias ____________________

completer = <mycli.sqlcompleter.SQLCompleter object at 0x7fffecbe43c8>
complete_event = <Mock id='140737164944496'>

    def test_suggested_column_names_with_alias(completer, complete_event):
        """Suggest column names on table alias and dot.

        :param completer:
        :param complete_event:
        :return:

        """
        text = 'SELECT u. from users u'
        position = len('SELECT u.')
        result = set(completer.get_completions(
            Document(text=text, cursor_position=position),
>           complete_event))

complete_event = <Mock id='140737164944496'>
completer  = <mycli.sqlcompleter.SQLCompleter object at 0x7fffecbe43c8>
position   = 9
text       = 'SELECT u. from users u'

test/test_smart_completion_public_schema_only.py:161:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='*', start_position=0, display=FormattedText([('', '*')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='*', start_position=0, display=FormattedText([('', '*')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
_____________________ test_suggested_multiple_column_names _____________________

completer = <mycli.sqlcompleter.SQLCompleter object at 0x7fffecb94390>
complete_event = <Mock id='140737164715120'>

    def test_suggested_multiple_column_names(completer, complete_event):
        """Suggest column and function names when selecting multiple columns from
        table.

        :param completer:
        :param complete_event:
        :return:

        """
        text = 'SELECT id,  from users u'
        position = len('SELECT id, ')
        result = set(completer.get_completions(
            Document(text=text, cursor_position=position),
>           complete_event))

complete_event = <Mock id='140737164715120'>
completer  = <mycli.sqlcompleter.SQLCompleter object at 0x7fffecb94390>
position   = 11
text       = 'SELECT id,  from users u'

test/test_smart_completion_public_schema_only.py:183:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='*', start_position=0, display=FormattedText([('', '*')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='*', start_position=0, display=FormattedText([('', '*')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
_______________ test_suggested_multiple_column_names_with_alias ________________

completer = <mycli.sqlcompleter.SQLCompleter object at 0x7fffecbd0390>
complete_event = <Mock id='140737165197496'>

    def test_suggested_multiple_column_names_with_alias(completer, complete_event):
        """Suggest column names on table alias and dot when selecting multiple
        columns from table.

        :param completer:
        :param complete_event:
        :return:

        """
        text = 'SELECT u.id, u. from users u'
        position = len('SELECT u.id, u.')
        result = set(completer.get_completions(
            Document(text=text, cursor_position=position),
>           complete_event))

complete_event = <Mock id='140737165197496'>
completer  = <mycli.sqlcompleter.SQLCompleter object at 0x7fffecbd0390>
position   = 15
text       = 'SELECT u.id, u. from users u'

test/test_smart_completion_public_schema_only.py:208:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='*', start_position=0, display=FormattedText([('', '*')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='*', start_position=0, display=FormattedText([('', '*')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
________________ test_suggested_multiple_column_names_with_dot _________________

completer = <mycli.sqlcompleter.SQLCompleter object at 0x7fffecc014a8>
complete_event = <Mock id='140737164486080'>

    def test_suggested_multiple_column_names_with_dot(completer, complete_event):
        """Suggest column names on table names and dot when selecting multiple
        columns from table.

        :param completer:
        :param complete_event:
        :return:

        """
        text = 'SELECT users.id, users. from users u'
        position = len('SELECT users.id, users.')
        result = set(completer.get_completions(
            Document(text=text, cursor_position=position),
>           complete_event))

complete_event = <Mock id='140737164486080'>
completer  = <mycli.sqlcompleter.SQLCompleter object at 0x7fffecc014a8>
position   = 23
text       = 'SELECT users.id, users. from users u'

test/test_smart_completion_public_schema_only.py:230:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='*', start_position=0, display=FormattedText([('', '*')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='*', start_position=0, display=FormattedText([('', '*')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
_______________________ test_suggested_aliases_after_on ________________________

completer = <mycli.sqlcompleter.SQLCompleter object at 0x7fffecbd0a20>
complete_event = <Mock id='140737165199456'>

    def test_suggested_aliases_after_on(completer, complete_event):
        text = 'SELECT u.name, o.id FROM users u JOIN orders o ON '
        position = len('SELECT u.name, o.id FROM users u JOIN orders o ON ')
        result = set(completer.get_completions(
            Document(text=text, cursor_position=position),
>           complete_event))

complete_event = <Mock id='140737165199456'>
completer  = <mycli.sqlcompleter.SQLCompleter object at 0x7fffecbd0a20>
position   = 50
text       = 'SELECT u.name, o.id FROM users u JOIN orders o ON '

test/test_smart_completion_public_schema_only.py:244:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='o', start_position=0, display=FormattedText([('', 'o')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='o', start_position=0, display=FormattedText([('', 'o')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
__________________ test_suggested_aliases_after_on_right_side __________________

completer = <mycli.sqlcompleter.SQLCompleter object at 0x7fffecb229e8>
complete_event = <Mock id='140737164951624'>

    def test_suggested_aliases_after_on_right_side(completer, complete_event):
        text = 'SELECT u.name, o.id FROM users u JOIN orders o ON o.user_id = '
        position = len(
            'SELECT u.name, o.id FROM users u JOIN orders o ON o.user_id = ')
        result = set(completer.get_completions(
            Document(text=text, cursor_position=position),
>           complete_event))

complete_event = <Mock id='140737164951624'>
completer  = <mycli.sqlcompleter.SQLCompleter object at 0x7fffecb229e8>
position   = 62
text       = 'SELECT u.name, o.id FROM users u JOIN orders o ON o.user_id = '

test/test_smart_completion_public_schema_only.py:256:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='o', start_position=0, display=FormattedText([('', 'o')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='o', start_position=0, display=FormattedText([('', 'o')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
________________________ test_suggested_tables_after_on ________________________

completer = <mycli.sqlcompleter.SQLCompleter object at 0x7fffedf29c50>
complete_event = <Mock id='140737186456240'>

    def test_suggested_tables_after_on(completer, complete_event):
        text = 'SELECT users.name, orders.id FROM users JOIN orders ON '
        position = len('SELECT users.name, orders.id FROM users JOIN orders ON ')
        result = set(completer.get_completions(
            Document(text=text, cursor_position=position),
>           complete_event))

complete_event = <Mock id='140737186456240'>
completer  = <mycli.sqlcompleter.SQLCompleter object at 0x7fffedf29c50>
position   = 55
text       = 'SELECT users.name, orders.id FROM users JOIN orders ON '

test/test_smart_completion_public_schema_only.py:267:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='orders', start_position=0, display=FormattedText([('', 'orders')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='orders', start_position=0, display=FormattedText([('', 'orders')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
__________________ test_suggested_tables_after_on_right_side ___________________

completer = <mycli.sqlcompleter.SQLCompleter object at 0x7fffecb92828>
complete_event = <Mock id='140737164943656'>

    def test_suggested_tables_after_on_right_side(completer, complete_event):
        text = 'SELECT users.name, orders.id FROM users JOIN orders ON orders.user_id = '
        position = len(
            'SELECT users.name, orders.id FROM users JOIN orders ON orders.user_id = ')
        result = set(completer.get_completions(
            Document(text=text, cursor_position=position),
>           complete_event))

complete_event = <Mock id='140737164943656'>
completer  = <mycli.sqlcompleter.SQLCompleter object at 0x7fffecb92828>
position   = 72
text       = 'SELECT users.name, orders.id FROM users JOIN orders ON orders.user_id = '

test/test_smart_completion_public_schema_only.py:279:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='orders', start_position=0, display=FormattedText([('', 'orders')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='orders', start_position=0, display=FormattedText([('', 'orders')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
_________________________ test_table_names_after_from __________________________

completer = <mycli.sqlcompleter.SQLCompleter object at 0x7fffecb5a198>
complete_event = <Mock id='140737164715848'>

    def test_table_names_after_from(completer, complete_event):
        text = 'SELECT * FROM '
        position = len('SELECT * FROM ')
        result = set(completer.get_completions(
            Document(text=text, cursor_position=position),
>           complete_event))

complete_event = <Mock id='140737164715848'>
completer  = <mycli.sqlcompleter.SQLCompleter object at 0x7fffecb5a198>
position   = 14
text       = 'SELECT * FROM '

test/test_smart_completion_public_schema_only.py:290:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='`réveillé`', start_position=0, display=FormattedText([('', '`réveillé`')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='`réveillé`', start_position=0, display=FormattedText([('', '`réveillé`')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
_________________________ test_auto_escaped_col_names __________________________

completer = <mycli.sqlcompleter.SQLCompleter object at 0x7fffee0c67f0>
complete_event = <Mock id='140737185575152'>

    def test_auto_escaped_col_names(completer, complete_event):
        text = 'SELECT  from `select`'
        position = len('SELECT ')
        result = set(completer.get_completions(
            Document(text=text, cursor_position=position),
>           complete_event))

complete_event = <Mock id='140737185575152'>
completer  = <mycli.sqlcompleter.SQLCompleter object at 0x7fffee0c67f0>
position   = 7
text       = 'SELECT  from `select`'

test/test_smart_completion_public_schema_only.py:304:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='*', start_position=0, display=FormattedText([('', '*')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='*', start_position=0, display=FormattedText([('', '*')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
_________________________ test_un_escaped_table_names __________________________

completer = <mycli.sqlcompleter.SQLCompleter object at 0x7fffee0fdeb8>
complete_event = <Mock id='140737165030400'>

    def test_un_escaped_table_names(completer, complete_event):
        text = 'SELECT  from réveillé'
        position = len('SELECT ')
        result = set(completer.get_completions(
            Document(text=text, cursor_position=position),
>           complete_event))

complete_event = <Mock id='140737165030400'>
completer  = <mycli.sqlcompleter.SQLCompleter object at 0x7fffee0fdeb8>
position   = 7
text       = 'SELECT  from réveillé'

test/test_smart_completion_public_schema_only.py:320:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='*', start_position=0, display=FormattedText([('', '*')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='*', start_position=0, display=FormattedText([('', '*')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
_________________ test_file_name_completion[source -expected0] _________________

completer = <mycli.sqlcompleter.SQLCompleter object at 0x7fffedfa3128>
complete_event = <Mock id='140737164487760'>, text = 'source '
expected = [('~', 0), ('/', 0), ('.', 0), ('..', 0)]

    @patch('mycli.packages.filepaths.list_path', new=dummy_list_path)
    @pytest.mark.parametrize('text,expected', [
        ('source ',  [('~', 0),
                      ('/', 0),
                      ('.', 0),
                      ('..', 0)]),
        ('source /', [('dir1', 0),
                      ('file1.sql', 0),
                      ('file2.sql', 0)]),
        ('source /dir1/', [('subdir1', 0),
                           ('subfile1.sql', 0),
                           ('subfile2.sql', 0)]),
        ('source /dir1/subdir1/', [('lastfile.sql', 0)]),
    ])
    def test_file_name_completion(completer, complete_event, text, expected):
        position = len(text)
        result = set(completer.get_completions(
            Document(text=text, cursor_position=position),
>           complete_event))

complete_event = <Mock id='140737164487760'>
completer  = <mycli.sqlcompleter.SQLCompleter object at 0x7fffedfa3128>
expected   = [('~', 0), ('/', 0), ('.', 0), ('..', 0)]
position   = 7
text       = 'source '

test/test_smart_completion_public_schema_only.py:368:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='.', start_position=0, display=FormattedText([('', '.')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='.', start_position=0, display=FormattedText([('', '.')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
________________ test_file_name_completion[source /-expected1] _________________

completer = <mycli.sqlcompleter.SQLCompleter object at 0x7fffecba5cc0>
complete_event = <Mock id='140737165022600'>, text = 'source /'
expected = [('dir1', 0), ('file1.sql', 0), ('file2.sql', 0)]

    @patch('mycli.packages.filepaths.list_path', new=dummy_list_path)
    @pytest.mark.parametrize('text,expected', [
        ('source ',  [('~', 0),
                      ('/', 0),
                      ('.', 0),
                      ('..', 0)]),
        ('source /', [('dir1', 0),
                      ('file1.sql', 0),
                      ('file2.sql', 0)]),
        ('source /dir1/', [('subdir1', 0),
                           ('subfile1.sql', 0),
                           ('subfile2.sql', 0)]),
        ('source /dir1/subdir1/', [('lastfile.sql', 0)]),
    ])
    def test_file_name_completion(completer, complete_event, text, expected):
        position = len(text)
        result = set(completer.get_completions(
            Document(text=text, cursor_position=position),
>           complete_event))

complete_event = <Mock id='140737165022600'>
completer  = <mycli.sqlcompleter.SQLCompleter object at 0x7fffecba5cc0>
expected   = [('dir1', 0), ('file1.sql', 0), ('file2.sql', 0)]
position   = 8
text       = 'source /'

test/test_smart_completion_public_schema_only.py:368:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='dir1', start_position=0, display=FormattedText([('', 'dir1')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='dir1', start_position=0, display=FormattedText([('', 'dir1')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
______________ test_file_name_completion[source /dir1/-expected2] ______________

completer = <mycli.sqlcompleter.SQLCompleter object at 0x7fffecb54748>
complete_event = <Mock id='140737164692280'>, text = 'source /dir1/'
expected = [('subdir1', 0), ('subfile1.sql', 0), ('subfile2.sql', 0)]

    @patch('mycli.packages.filepaths.list_path', new=dummy_list_path)
    @pytest.mark.parametrize('text,expected', [
        ('source ',  [('~', 0),
                      ('/', 0),
                      ('.', 0),
                      ('..', 0)]),
        ('source /', [('dir1', 0),
                      ('file1.sql', 0),
                      ('file2.sql', 0)]),
        ('source /dir1/', [('subdir1', 0),
                           ('subfile1.sql', 0),
                           ('subfile2.sql', 0)]),
        ('source /dir1/subdir1/', [('lastfile.sql', 0)]),
    ])
    def test_file_name_completion(completer, complete_event, text, expected):
        position = len(text)
        result = set(completer.get_completions(
            Document(text=text, cursor_position=position),
>           complete_event))

complete_event = <Mock id='140737164692280'>
completer  = <mycli.sqlcompleter.SQLCompleter object at 0x7fffecb54748>
expected   = [('subdir1', 0), ('subfile1.sql', 0), ('subfile2.sql', 0)]
position   = 13
text       = 'source /dir1/'

test/test_smart_completion_public_schema_only.py:368:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='subdir1', start_position=0, display=FormattedText([('', 'subdir1')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='subdir1', start_position=0, display=FormattedText([('', 'subdir1')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
__________ test_file_name_completion[source /dir1/subdir1/-expected3] __________

completer = <mycli.sqlcompleter.SQLCompleter object at 0x7fffecbc37b8>
complete_event = <Mock id='140737163651952'>, text = 'source /dir1/subdir1/'
expected = [('lastfile.sql', 0)]

    @patch('mycli.packages.filepaths.list_path', new=dummy_list_path)
    @pytest.mark.parametrize('text,expected', [
        ('source ',  [('~', 0),
                      ('/', 0),
                      ('.', 0),
                      ('..', 0)]),
        ('source /', [('dir1', 0),
                      ('file1.sql', 0),
                      ('file2.sql', 0)]),
        ('source /dir1/', [('subdir1', 0),
                           ('subfile1.sql', 0),
                           ('subfile2.sql', 0)]),
        ('source /dir1/subdir1/', [('lastfile.sql', 0)]),
    ])
    def test_file_name_completion(completer, complete_event, text, expected):
        position = len(text)
        result = set(completer.get_completions(
            Document(text=text, cursor_position=position),
>           complete_event))

complete_event = <Mock id='140737163651952'>
completer  = <mycli.sqlcompleter.SQLCompleter object at 0x7fffecbc37b8>
expected   = [('lastfile.sql', 0)]
position   = 21
text       = 'source /dir1/subdir1/'

test/test_smart_completion_public_schema_only.py:368:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='lastfile.sql', start_position=0, display=FormattedText([('', 'lastfile.sql')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='lastfile.sql', start_position=0, display=FormattedText([('', 'lastfile.sql')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
=============================== warnings summary ===============================
test/test_sqlexecute.py:171
  /build/mycli-1.19.0/test/test_sqlexecute.py:171: DeprecationWarning: invalid escape sequence \G
    results = run(executor, "\\f test-ae \G")

-- Docs: https://docs.pytest.org/en/latest/warnings.html
 26 failed, 160 passed, 60 skipped, 1 xfailed, 1 xpassed, 1 warnings in 6.40 seconds
builder for '/nix/store/z0igkmpb9v0n3s15l1gl34vj2aqgj45d-mycli-1.19.0.drv' failed with exit code 1
error: build of '/nix/store/z0igkmpb9v0n3s15l1gl34vj2aqgj45d-mycli-1.19.0.drv' failed
```
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.104, NixOS, 19.09pre171786.34aa254f9eb (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.09pre171786.34aa254f9eb"`
 - channels(ldlework): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57093
