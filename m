From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IBus input methods having no effect in GTK2
Date: Fri, 18 Dec 2015 20:44:07 +0000
Message-ID: <11558.c165893966@nixpkgs.nixlore.dev>
In-Reply-To: <11558@nixpkgs.nixlore.dev>
References: <11558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11558#issuecomment-165893966
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have `dconf` installed for both root and user, but still nothing happens (even after rebooting). The `ibus` package does do proper [wrapping](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/inputmethods/ibus/default.nix#L33) these days, so that shouldn't be an issue.

I'll ask around the IBus people to see whether I can do any more troubleshooting.
