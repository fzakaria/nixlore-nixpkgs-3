From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackage.nipype: fix build
Date: Sat, 31 Mar 2018 15:25:07 +0000
Message-ID: <37952.c377700707@nixpkgs.nixlore.dev>
In-Reply-To: <37952@nixpkgs.nixlore.dev>
References: <37952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37952#issuecomment-377700707
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37952&attempt_id=509b5ab6-dbca-47ff-9ab9-dcf758e288db)

Attempted: python2.pkgs.nipype, python3.pkgs.nipype

Partial log (click to expand)
```
/build/nipype-1.0.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s1wbyclq6cc4152jlw9jh1phjicyaw7d-python3.6-nipype-1.0.1
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/s1wbyclq6cc4152jlw9jh1phjicyaw7d-python3.6-nipype-1.0.1/lib  /nix/store/s1wbyclq6cc4152jlw9jh1phjicyaw7d-python3.6-nipype-1.0.1/bin
patching script interpreter paths in /nix/store/s1wbyclq6cc4152jlw9jh1phjicyaw7d-python3.6-nipype-1.0.1
checking for references to /build in /nix/store/s1wbyclq6cc4152jlw9jh1phjicyaw7d-python3.6-nipype-1.0.1...
wrapping `/nix/store/s1wbyclq6cc4152jlw9jh1phjicyaw7d-python3.6-nipype-1.0.1/bin/nipypecli'...
/nix/store/cri2jg0z0kxrmiq81w9n0phdngcxn9i1-python2.7-nipype-1.0.1
/nix/store/s1wbyclq6cc4152jlw9jh1phjicyaw7d-python3.6-nipype-1.0.1
```
