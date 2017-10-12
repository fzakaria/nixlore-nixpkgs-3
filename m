From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] translate-toolkit: Init at 2.2.5
Date: Thu, 12 Oct 2017 11:15:26 +0000
Message-ID: <30307.c336097431@nixpkgs.nixlore.dev>
In-Reply-To: <30307@nixpkgs.nixlore.dev>
References: <30307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30307#issuecomment-336097431
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages which can be used as both stay in `python-packages.nix`. However we sometimes add a reference from `all-packages.nix`:

```
translate-toolkit = python3Packages.translate-tookit;
```
