From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] gnupg: 2.2.6 -> 2.2.8
Date: Sun, 10 Jun 2018 22:35:53 +0000
Message-ID: <41809.c396087459@nixpkgs.nixlore.dev>
In-Reply-To: <41809@nixpkgs.nixlore.dev>
References: <41809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41809#issuecomment-396087459
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41809&attempt_id=c2776564-2b32-4bc9-bce7-243915ea5d83)

Attempted: gnupg

Partial log (click to expand)
```
shrinking /nix/store/i0jm0xyk14lm613pjcdcp18vqm5anf9n-gnupg-2.2.8/bin/kbxutil
gzipping man pages under /nix/store/i0jm0xyk14lm613pjcdcp18vqm5anf9n-gnupg-2.2.8/share/man/
strip is /nix/store/ppn001bfygzlqx4h50n9zgxc3kqv2d6k-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/i0jm0xyk14lm613pjcdcp18vqm5anf9n-gnupg-2.2.8/lib  /nix/store/i0jm0xyk14lm613pjcdcp18vqm5anf9n-gnupg-2.2.8/libexec  /nix/store/i0jm0xyk14lm613pjcdcp18vqm5anf9n-gnupg-2.2.8/bin  /nix/store/i0jm0xyk14lm613pjcdcp18vqm5anf9n-gnupg-2.2.8/sbin
patching script interpreter paths in /nix/store/i0jm0xyk14lm613pjcdcp18vqm5anf9n-gnupg-2.2.8
/nix/store/i0jm0xyk14lm613pjcdcp18vqm5anf9n-gnupg-2.2.8/sbin/applygnupgdefaults: interpreter directive changed from "/bin/sh" to "/nix/store/1gk1g42x90yp3avlz3grxv917ppvqf5s-bash-4.4-p12/bin/sh"
/nix/store/i0jm0xyk14lm613pjcdcp18vqm5anf9n-gnupg-2.2.8/sbin/addgnupghome: interpreter directive changed from "/bin/sh" to "/nix/store/1gk1g42x90yp3avlz3grxv917ppvqf5s-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/i0jm0xyk14lm613pjcdcp18vqm5anf9n-gnupg-2.2.8...
moving /nix/store/i0jm0xyk14lm613pjcdcp18vqm5anf9n-gnupg-2.2.8/sbin/* to /nix/store/i0jm0xyk14lm613pjcdcp18vqm5anf9n-gnupg-2.2.8/bin
/nix/store/i0jm0xyk14lm613pjcdcp18vqm5anf9n-gnupg-2.2.8
```
