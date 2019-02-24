From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Try to package gaminganywhere
Date: Sun, 24 Feb 2019 14:09:35 +0000
Message-ID: <56273.c466780526@nixpkgs.nixlore.dev>
In-Reply-To: <56273@nixpkgs.nixlore.dev>
References: <56273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56273#issuecomment-466780526
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is part of ffmpeg package.

You can find where the pkg-config file is using [nix-index](https://github.com/bennofs/nix-index) tool:

```
nix run nixpkgs.nix-index -c nix-index
nix run nixpkgs.nix-index -c nix-locate libswscale.pc
```

or by sending `,locate libswscale.pc` command on our IRC channel.
