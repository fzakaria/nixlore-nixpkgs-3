From: "dpino" <dpino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix ruby built
Date: Mon, 21 Aug 2017 13:44:52 +0000
Message-ID: <28083.c323747355@nixpkgs.nixlore.dev>
In-Reply-To: <28083@nixpkgs.nixlore.dev>
References: <28083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28083#issuecomment-323747355
X-GitHub-Login: dpino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm 

```
$ nix-env --version
nix-env (Nix) 1.11.13
```

OTOH, I cannot reproduce the issue anymore. I've to work on this machine, so I cannot keep it on the same state. I don't know what I've done that fixed the issue. I believe it was a `sudo nixos-rebuild switch`, but I'm not sure about it. Does it make sense?
