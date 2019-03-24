From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive.combine: use your own packages
Date: Sun, 24 Mar 2019 10:18:30 +0000
Message-ID: <17748.c475945528@nixpkgs.nixlore.dev>
In-Reply-To: <17748@nixpkgs.nixlore.dev>
References: <17748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17748#issuecomment-475945528
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I published a packaging of [MinionPro in my overlay](https://github.com/clefru/nur-packages/blob/master/pkgs/minionpro/default.nix
). [Here](https://gist.github.com/clefru/9ed1186bf0b76d27e0ad20cbd9966b87) is how I use this with texlive.combine. The postBuild part is specific to minion pro. Hope that helps.
