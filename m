From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add gcc-arm-embedded.
Date: Sat, 29 Mar 2014 17:01:47 +0000
Message-ID: <2061.c39001632@nixpkgs.nixlore.dev>
In-Reply-To: <2061@nixpkgs.nixlore.dev>
References: <2061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2061#issuecomment-39001632
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed, thanks!

Btw, we also have pre-compiled GCC ARM toolchains from Mentor Graphics:

```
$ nix-env -qaP | grep arm
[...]
nixos.pkgs.mentorToolchains.armEabi              sourcery-codebench-lite-arm-eabi-2013.05-23
nixos.pkgs.mentorToolchains.armLinuxGnuEabi      sourcery-codebench-lite-arm-linux-gnueabi-2013.05-24
```

They also provide compilers for other architectures, but I've not added them (yet).
