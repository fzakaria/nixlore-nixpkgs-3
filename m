From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sdrangel broken
Date: Sun, 10 May 2020 19:31:37 +0000
Message-ID: <87511.c626377880@nixpkgs.nixlore.dev>
In-Reply-To: <87511@nixpkgs.nixlore.dev>
References: <87511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87511#issuecomment-626377880
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[lukegb@porcorosso:~/nixpkgs]$ git status
HEAD detached at d6c1b566b77
nothing to commit, working tree clean

[lukegb@porcorosso:~/nixpkgs]$ nix run -f ./ sdrangel --substituters "https://cache.nixos.org" -c sdrangel
2020-05-10 20:30:35.668 (W) Attribute Qt::AA_EnableHighDpiScaling must be set before QCoreApplication is created.
2020-05-10 20:30:35.668 (I) SDRangel 4.11.7 Qt 5.12.7 64b x86_64 NixOS 20.09 (Nightingale) DSP Rx:24b Tx:16b PID 31787
```

Seems to work for me on an amd64 system.
