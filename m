From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: $EDITOR is set to nano with "services.emacs.defaultEditor = true"
Date: Mon, 01 Oct 2018 21:35:14 +0000
Message-ID: <47503.c426071243@nixpkgs.nixlore.dev>
In-Reply-To: <47503@nixpkgs.nixlore.dev>
References: <47503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47503#issuecomment-426071243
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 Strange, it should be set [by this line](https://github.com/NixOS/nixpkgs/blob/a3d86b49b4c927f1dbb01083c04a6500defac4b3/nixos/modules/services/editors/emacs.nix#L103)
