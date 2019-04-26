From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pulseeffects requires gnome3-dconf
Date: Fri, 26 Apr 2019 11:09:18 +0000
Message-ID: <54341.c487020098@nixpkgs.nixlore.dev>
In-Reply-To: <54341@nixpkgs.nixlore.dev>
References: <54341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54341#issuecomment-487020098
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`programs.dconf.enable = true` should be sufficient. Particularly this line:

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/dconf.nix#L35

If there is some other error, let me know.
