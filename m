From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-vpn: disable Python metadata check
Date: Sat, 26 Dec 2026 11:05:24 +0000
Message-ID: <607213.rc5060180058@nixpkgs.nixlore.dev>
In-Reply-To: <607213.patch.b1ab9bf05211@nixpkgs.nixlore.dev>
References: <607213@nixpkgs.nixlore.dev> <607213.patch.b1ab9bf05211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607213#discussion_r5060180058
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-vpn/linux.nix b/pkgs/by-name/pr/proton-vpn/linux.nix

```suggestion
  pname = "proton-vpn-gtk-app";
```
and change the attribute name so we're aligned with other distros: https://repology.org/project/proton-vpn-gtk-app
