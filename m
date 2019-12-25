From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildLayeredImage can fail when other nix builds are in progress
Date: Wed, 25 Dec 2019 11:02:43 +0000
Message-ID: <75888.c568886129@nixpkgs.nixlore.dev>
In-Reply-To: <75888@nixpkgs.nixlore.dev>
References: <75888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75888#issuecomment-568886129
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I don't understand your issue:( So, some raw ideas...
- Did you compare the links (sym vs hard)? 
- Do you have the Nix option `auto-optimise-store` set (not sure it's relevant)?
- Could you try without it (not sure it's relevant)?
- Is tar able to tell you what changed (i don't think so)?
