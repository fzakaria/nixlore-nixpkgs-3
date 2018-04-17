From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gflags: alias to google-gflags
Date: Tue, 17 Apr 2018 15:40:50 +0000
Message-ID: <39075.c382039582@nixpkgs.nixlore.dev>
In-Reply-To: <39075@nixpkgs.nixlore.dev>
References: <39075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39075#issuecomment-382039582
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39075&attempt_id=67ba05b2-dc8a-4b22-bd79-36c685891914)

Attempted: gflags

Partial log (click to expand)
```
-- Installing: /nix/store/nq8d414sx5mlc253fh87a7wq1d897jxb-google-gflags-2.2.1/lib/cmake/gflags/gflags-targets.cmake
-- Installing: /nix/store/nq8d414sx5mlc253fh87a7wq1d897jxb-google-gflags-2.2.1/lib/cmake/gflags/gflags-targets-release.cmake
-- Installing: /nix/store/nq8d414sx5mlc253fh87a7wq1d897jxb-google-gflags-2.2.1/bin/gflags_completions.sh
-- Installing: /nix/store/nq8d414sx5mlc253fh87a7wq1d897jxb-google-gflags-2.2.1/lib/pkgconfig/gflags.pc
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/nq8d414sx5mlc253fh87a7wq1d897jxb-google-gflags-2.2.1/lib  /nix/store/nq8d414sx5mlc253fh87a7wq1d897jxb-google-gflags-2.2.1/bin
patching script interpreter paths in /nix/store/nq8d414sx5mlc253fh87a7wq1d897jxb-google-gflags-2.2.1
/nix/store/nq8d414sx5mlc253fh87a7wq1d897jxb-google-gflags-2.2.1/bin/gflags_completions.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/nq8d414sx5mlc253fh87a7wq1d897jxb-google-gflags-2.2.1
```
