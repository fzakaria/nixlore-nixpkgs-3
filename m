From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desmume: avoid errors with with -fpermissive
Date: Sun, 04 Mar 2018 04:15:54 +0000
Message-ID: <36276.c370200783@nixpkgs.nixlore.dev>
In-Reply-To: <36276@nixpkgs.nixlore.dev>
References: <36276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36276#issuecomment-370200783
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36276&attempt_id=2ea8007f-e76e-4158-be2e-2d16e6f28d92)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q9az497sqn6zpn5hsn5v8c1q5lcppp75-desmume-0.9.11
shrinking /nix/store/q9az497sqn6zpn5hsn5v8c1q5lcppp75-desmume-0.9.11/bin/desmume-cli
shrinking /nix/store/q9az497sqn6zpn5hsn5v8c1q5lcppp75-desmume-0.9.11/bin/desmume
gzipping man pages under /nix/store/q9az497sqn6zpn5hsn5v8c1q5lcppp75-desmume-0.9.11/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/q9az497sqn6zpn5hsn5v8c1q5lcppp75-desmume-0.9.11/bin 
patching script interpreter paths in /nix/store/q9az497sqn6zpn5hsn5v8c1q5lcppp75-desmume-0.9.11
checking for references to /tmp/nix-build-desmume-0.9.11.drv-0 in /nix/store/q9az497sqn6zpn5hsn5v8c1q5lcppp75-desmume-0.9.11...
/nix/store/q9az497sqn6zpn5hsn5v8c1q5lcppp75-desmume-0.9.11
```
