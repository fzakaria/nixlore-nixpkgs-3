From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu: enable smartcard support
Date: Fri, 12 Oct 2018 21:19:48 +0000
Message-ID: <48282.c429465565@nixpkgs.nixlore.dev>
In-Reply-To: <48282@nixpkgs.nixlore.dev>
References: <48282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48282#issuecomment-429465565
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48282&attempt_id=5ea6968c-e8e0-4179-89a9-2805fc08b5f8)

Attempted: libcacard, qemu

The following builds were skipped because they don't evaluate on x86_64-darwin: spice

Partial log (click to expand)
```
find: '/nix/store/5aasavx97vzaisd8c98pavnzmfl5c4yp-qemu-3.0.0-ga': No such file or directory
find: '/nix/store/5aasavx97vzaisd8c98pavnzmfl5c4yp-qemu-3.0.0-ga': No such file or directory
find: '/nix/store/5aasavx97vzaisd8c98pavnzmfl5c4yp-qemu-3.0.0-ga': No such file or directory
find: '/nix/store/5aasavx97vzaisd8c98pavnzmfl5c4yp-qemu-3.0.0-ga': No such file or directory
find: '/nix/store/5aasavx97vzaisd8c98pavnzmfl5c4yp-qemu-3.0.0-ga': No such file or directory
find: '/nix/store/5aasavx97vzaisd8c98pavnzmfl5c4yp-qemu-3.0.0-ga': No such file or directory
find: '/nix/store/5aasavx97vzaisd8c98pavnzmfl5c4yp-qemu-3.0.0-ga': No such file or directory
find: '/nix/store/5aasavx97vzaisd8c98pavnzmfl5c4yp-qemu-3.0.0-ga': No such file or directory
/nix/store/l5ik7fba3ham9zvmy97llxyjjr57fg7m-libcacard-2.6.1
/nix/store/lm2px70v1hx4x2v0xzbgfaymw8jg83q1-qemu-3.0.0
```
