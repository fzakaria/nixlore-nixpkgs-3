From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling dconf doesn't create /etc/dconf/db
Date: Thu, 23 Apr 2020 02:22:31 +0000
Message-ID: <85546.c618138255@nixpkgs.nixlore.dev>
In-Reply-To: <85546@nixpkgs.nixlore.dev>
References: <85546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85546#issuecomment-618138255
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Are you seeing a service fail to commit changes?

I was trying to get https://github.com/NixOS/nixpkgs/pull/85553 to work.

> In that case the service might need a dconf profile ala. ibus and gdm.

I found https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/i18n/input-method/ibus.nix#L67 and https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/gdm.nix#L248 but I'm not sure how to proceed.

@jtojnar idk, I'm totally new to dconf; just going by the error messages.
