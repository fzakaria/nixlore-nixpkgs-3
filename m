From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] gstreamer 1.16.1
Date: Thu, 14 Nov 2019 03:10:58 +0000
Message-ID: <70690.c553704175@nixpkgs.nixlore.dev>
In-Reply-To: <70690@nixpkgs.nixlore.dev>
References: <70690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70690#issuecomment-553704175
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mesonbuild/meson/pull/5980 fixed

```
Traceback (most recent call last):
  File "/nix/store/86fh8srw51c2nnawn5y6flmsj6mz3nvd-meson-0.51.2/lib/python3.7/site-packages/mesonbuild/mesonmain.py", line 127, in run
    return options.run_func(options)
  File "/nix/store/86fh8srw51c2nnawn5y6flmsj6mz3nvd-meson-0.51.2/lib/python3.7/site-packages/mesonbuild/msetup.py", line 241, in run
    app.generate()
  File "/nix/store/86fh8srw51c2nnawn5y6flmsj6mz3nvd-meson-0.51.2/lib/python3.7/site-packages/mesonbuild/msetup.py", line 159, in generate
    self._generate(env)
  File "/nix/store/86fh8srw51c2nnawn5y6flmsj6mz3nvd-meson-0.51.2/lib/python3.7/site-packages/mesonbuild/msetup.py", line 188, in _generate
    intr.run()
  File "/nix/store/86fh8srw51c2nnawn5y6flmsj6mz3nvd-meson-0.51.2/lib/python3.7/site-packages/mesonbuild/interpreter.py", line 3924, in run
    super().run()
  File "/nix/store/86fh8srw51c2nnawn5y6flmsj6mz3nvd-meson-0.51.2/lib/python3.7/site-packages/mesonbuild/interpreterbase.py", line 412, in run
    self.evaluate_codeblock(self.ast, start=1)
  File "/nix/store/86fh8srw51c2nnawn5y6flmsj6mz3nvd-meson-0.51.2/lib/python3.7/site-packages/mesonbuild/interpreterbase.py", line 436, in evaluate_codeblock
    raise e
  File "/nix/store/86fh8srw51c2nnawn5y6flmsj6mz3nvd-meson-0.51.2/lib/python3.7/site-packages/mesonbuild/interpreterbase.py", line 430, in evaluate_codeblock
    self.evaluate_statement(cur)
  File "/nix/store/86fh8srw51c2nnawn5y6flmsj6mz3nvd-meson-0.51.2/lib/python3.7/site-packages/mesonbuild/interpreterbase.py", line 451, in evaluate_statement
    return self.evaluate_if(cur)
  File "/nix/store/86fh8srw51c2nnawn5y6flmsj6mz3nvd-meson-0.51.2/lib/python3.7/site-packages/mesonbuild/interpreterbase.py", line 516, in evaluate_if
    self.evaluate_codeblock(i.block)
  File "/nix/store/86fh8srw51c2nnawn5y6flmsj6mz3nvd-meson-0.51.2/lib/python3.7/site-packages/mesonbuild/interpreterbase.py", line 436, in evaluate_codeblock
    raise e
  File "/nix/store/86fh8srw51c2nnawn5y6flmsj6mz3nvd-meson-0.51.2/lib/python3.7/site-packages/mesonbuild/interpreterbase.py", line 430, in evaluate_codeblock
    self.evaluate_statement(cur)
  File "/nix/store/86fh8srw51c2nnawn5y6flmsj6mz3nvd-meson-0.51.2/lib/python3.7/site-packages/mesonbuild/interpreterbase.py", line 443, in evaluate_statement
    return self.assignment(cur)
  File "/nix/store/86fh8srw51c2nnawn5y6flmsj6mz3nvd-meson-0.51.2/lib/python3.7/site-packages/mesonbuild/interpreterbase.py", line 1053, in assignment
    value = self.evaluate_statement(node.value)
  File "/nix/store/86fh8srw51c2nnawn5y6flmsj6mz3nvd-meson-0.51.2/lib/python3.7/site-packages/mesonbuild/interpreterbase.py", line 441, in evaluate_statement
    return self.function_call(cur)
  File "/nix/store/86fh8srw51c2nnawn5y6flmsj6mz3nvd-meson-0.51.2/lib/python3.7/site-packages/mesonbuild/interpreterbase.py", line 778, in function_call
    return func(node, posargs, kwargs)
  File "/nix/store/86fh8srw51c2nnawn5y6flmsj6mz3nvd-meson-0.51.2/lib/python3.7/site-packages/mesonbuild/interpreterbase.py", line 285, in wrapped
    return f(*wrapped_args, **wrapped_kwargs)
  File "/nix/store/86fh8srw51c2nnawn5y6flmsj6mz3nvd-meson-0.51.2/lib/python3.7/site-packages/mesonbuild/interpreterbase.py", line 285, in wrapped
    return f(*wrapped_args, **wrapped_kwargs)
  File "/nix/store/86fh8srw51c2nnawn5y6flmsj6mz3nvd-meson-0.51.2/lib/python3.7/site-packages/mesonbuild/interpreterbase.py", line 285, in wrapped
    return f(*wrapped_args, **wrapped_kwargs)
  [Previous line repeated 1 more time]
  File "/nix/store/86fh8srw51c2nnawn5y6flmsj6mz3nvd-meson-0.51.2/lib/python3.7/site-packages/mesonbuild/interpreterbase.py", line 155, in wrapped
    ret = f(*wrapped_args, **wrapped_kwargs)
  File "/nix/store/86fh8srw51c2nnawn5y6flmsj6mz3nvd-meson-0.51.2/lib/python3.7/site-packages/mesonbuild/interpreterbase.py", line 174, in wrapped
    return f(*wrapped_args, **wrapped_kwargs)
  File "/nix/store/86fh8srw51c2nnawn5y6flmsj6mz3nvd-meson-0.51.2/lib/python3.7/site-packages/mesonbuild/interpreter.py", line 3035, in func_dependency
    d = self.dependency_impl(name, display_name, kwargs)
  File "/nix/store/86fh8srw51c2nnawn5y6flmsj6mz3nvd-meson-0.51.2/lib/python3.7/site-packages/mesonbuild/interpreter.py", line 3082, in dependency_impl
    dep = dependencies.find_external_dependency(name, self.environment, kwargs)
  File "/nix/store/86fh8srw51c2nnawn5y6flmsj6mz3nvd-meson-0.51.2/lib/python3.7/site-packages/mesonbuild/dependencies/base.py", line 2526, in find_external_dependency
    d = c()
  File "/nix/store/86fh8srw51c2nnawn5y6flmsj6mz3nvd-meson-0.51.2/lib/python3.7/site-packages/mesonbuild/dependencies/base.py", line 2389, in __init__
    self.detect(name, paths)
  File "/nix/store/86fh8srw51c2nnawn5y6flmsj6mz3nvd-meson-0.51.2/lib/python3.7/site-packages/mesonbuild/dependencies/base.py", line 2420, in detect
    incdir = self._get_framework_include_path(framework_path)
  File "/nix/store/86fh8srw51c2nnawn5y6flmsj6mz3nvd-meson-0.51.2/lib/python3.7/site-packages/mesonbuild/dependencies/base.py", line 2449, in _get_framework_include_path
    self._get_framework_latest_version(path))
  File "/nix/store/86fh8srw51c2nnawn5y6flmsj6mz3nvd-meson-0.51.2/lib/python3.7/site-packages/mesonbuild/dependencies/base.py", line 2441, in _get_framework_latest_version
    return 'Versions/{}/Headers'.format(sorted(versions)[-1]._s)
IndexError: list index out of range
```

but now there is

```
Traceback (most recent call last):
  File "/nix/store/yi7xpxy8zh02b45aync86mqxi7izs9c8-meson-0.51.2/lib/python3.7/site-packages/mesonbuild/mesonmain.py", line 127, in run
    return options.run_func(options)
  File "/nix/store/yi7xpxy8zh02b45aync86mqxi7izs9c8-meson-0.51.2/lib/python3.7/site-packages/mesonbuild/minstall.py", line 514, in run
    installer.do_install(datafilename)
  File "/nix/store/yi7xpxy8zh02b45aync86mqxi7izs9c8-meson-0.51.2/lib/python3.7/site-packages/mesonbuild/minstall.py", line 343, in do_install
    self.install_targets(d)
  File "/nix/store/yi7xpxy8zh02b45aync86mqxi7izs9c8-meson-0.51.2/lib/python3.7/site-packages/mesonbuild/minstall.py", line 492, in install_targets
    install_name_mappings, verbose=False)
  File "/nix/store/yi7xpxy8zh02b45aync86mqxi7izs9c8-meson-0.51.2/lib/python3.7/site-packages/mesonbuild/scripts/depfixer.py", line 462, in fix_rpath
    fix_darwin(fname, new_rpath, final_path, install_name_mappings)
  File "/nix/store/yi7xpxy8zh02b45aync86mqxi7izs9c8-meson-0.51.2/lib/python3.7/site-packages/mesonbuild/scripts/depfixer.py", line 427, in fix_darwin
    stderr=subprocess.DEVNULL)
  File "/nix/store/9a5bl4gvzdm69fvhwbwln5ld6vn55iyx-python3-3.7.5/lib/python3.7/subprocess.py", line 363, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '['install_name_tool', '/nix/store/h3qkfhr1mggkbi962h4gk5vh068vmycr-gst-plugins-bad-1.16.1/lib/gstreamer-1.0/libgstopenexr.dylib', '-id', '/nix/store/h3qkfhr1mggkbi962h4gk5vh068vmycr-gst-plugins-bad-1.16.1/lib/gstreamer-1.0/libgstopenexr.dylib', '-change', '@rpath/libgstopenexr.dylib', '/nix/store/h3qkfhr1mggkbi962h4gk5vh068vmycr-gst-plugins-bad-1.16.1/lib/gstreamer-1.0/libgstopenexr.dylib']' returned non-zero exit status 1.```
