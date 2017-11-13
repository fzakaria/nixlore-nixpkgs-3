From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installer builds derivations on host store
Date: Mon, 13 Nov 2017 16:36:04 +0000
Message-ID: <27307.c343977340@nixpkgs.nixlore.dev>
In-Reply-To: <27307@nixpkgs.nixlore.dev>
References: <27307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27307#issuecomment-343977340
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already do use `nixUnstable` inside `nixos-prepare-root`, which `nixos-install` uses, so I think we're already set for this. Could definitely just set up a remote store for this.
