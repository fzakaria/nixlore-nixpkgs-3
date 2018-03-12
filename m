From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.FileFnMatch: init at 0.02
Date: Mon, 12 Mar 2018 12:01:54 +0000
Message-ID: <36858.c372286619@nixpkgs.nixlore.dev>
In-Reply-To: <36858@nixpkgs.nixlore.dev>
References: <36858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36858#issuecomment-372286619
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36858&attempt_id=66d48b1a-cf7f-4d63-9beb-911a84989897)

Attempted: perlPackages.FileFnMatch

Partial log (click to expand)
```
post-installation fixup
Moving /nix/store/95kp6vsif2hklb5z61pi2qwkjq5amdyl-perl-File-FnMatch-0.02/share/man/man3 to /nix/store/alhy58dd9v17g1izanlkj5g127gwlfwh-perl-File-FnMatch-0.02-devdoc/share/man/man3
Removing empty /nix/store/95kp6vsif2hklb5z61pi2qwkjq5amdyl-perl-File-FnMatch-0.02/share/man/ and (possibly) its parents
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/95kp6vsif2hklb5z61pi2qwkjq5amdyl-perl-File-FnMatch-0.02/lib
patching script interpreter paths in /nix/store/95kp6vsif2hklb5z61pi2qwkjq5amdyl-perl-File-FnMatch-0.02
gzipping man pages under /nix/store/alhy58dd9v17g1izanlkj5g127gwlfwh-perl-File-FnMatch-0.02-devdoc/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/alhy58dd9v17g1izanlkj5g127gwlfwh-perl-File-FnMatch-0.02-devdoc
/nix/store/95kp6vsif2hklb5z61pi2qwkjq5amdyl-perl-File-FnMatch-0.02
```
