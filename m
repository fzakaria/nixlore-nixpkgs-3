From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Playonlinux complains about OpenGL and jq
Date: Tue, 26 Feb 2019 14:07:20 +0000
Message-ID: <56381.c467451143@nixpkgs.nixlore.dev>
In-Reply-To: <56381@nixpkgs.nixlore.dev>
References: <56381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56381#issuecomment-467451143
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mtrsk have you tried activating OpenGL on the system?

```
hardware.opengl.enable = true;
hardware.opengl.driSupport32Bit = true;
```

Might be similar to Steam: https://nixos.wiki/wiki/Steam

https://nixos.org/nixos/options.html#opengl
