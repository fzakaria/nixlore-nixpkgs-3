From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Rust support for vimPlugins.youcompleteme
Date: Tue, 26 Jan 2016 11:11:13 +0000
Message-ID: <12330.c174959687@nixpkgs.nixlore.dev>
In-Reply-To: <12330@nixpkgs.nixlore.dev>
References: <12330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12330#issuecomment-174959687
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting:
```
[100%] Building CXX object ycm/CMakeFiles/ycm_core.dir/Candidate.cpp.o
[100%] Linking CXX shared library /tmp/nix-build-vimplugin-youcompleteme-2016-01-20.drv-0/youcompleteme-d05bf55/third_party/ycmd/ycm_core.so
[100%] Built target ycm_core
Scanning dependencies of target ycm_support_libs
[100%] Built target ycm_support_libs
warning: GOPATH set to GOROOT (/nix/store/i38mc5nv6cyq09hwar5w0lb5c6hgm66r-go-1.5.3/share/go) has no effect
    Updating git repository `https://github.com/jwilm/iron-hmac`
Unable to update https://github.com/jwilm/iron-hmac?rev=fc4ac65a6036201f49dccb44380082830e91dd7e#fc4ac65a

Caused by:
  failed to clone into: /homeless-shelter/.cargo/git/db/iron-hmac-3dd75e341b5782e6

To learn more, run the command again with --verbose.
Traceback (most recent call last):
  File "../third_party/ycmd/build.py", line 327, in <module>
    Main()
  File "../third_party/ycmd/build.py", line 324, in Main
    BuildRacerd()
  File "../third_party/ycmd/build.py", line 296, in BuildRacerd
    subprocess.check_call( [ 'cargo', 'build', '--release' ] )
  File "/nix/store/d945ibfx9x185xf04b890y4f9g3cbb63-python-2.7.11/lib/python2.7/subprocess.py", line 540, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '['cargo', 'build', '--release']' returned non-zero exit status 101
builder for ‘/nix/store/w0zsdpffd6jgacvyn132x5ihsihymdmi-vimplugin-youcompleteme-2016-01-20.drv’ failed with exit code 1
error: build of ‘/nix/store/w0zsdpffd6jgacvyn132x5ihsihymdmi-vimplugin-youcompleteme-2016-01-20.drv’ failed
```
