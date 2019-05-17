From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum: 3.3.5 -> 3.3.6
Date: Fri, 17 May 2019 10:37:43 +0000
Message-ID: <61603.c493408462@nixpkgs.nixlore.dev>
In-Reply-To: <61603@nixpkgs.nixlore.dev>
References: <61603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61603#issuecomment-493408462
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can now do
```
nix-shell maintainers/scripts/update.nix --argstr package electrum
```
to do the bumps, if you like.
