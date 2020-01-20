From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-install` from the installation media unable to handle `builtins.fetchGit`
Date: Mon, 20 Jan 2020 22:10:24 +0000
Message-ID: <78127.c576444863@nixpkgs.nixlore.dev>
In-Reply-To: <78127@nixpkgs.nixlore.dev>
References: <78127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78127#issuecomment-576444863
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@snicket2100 You can add `gitFull` at https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/profiles/base.nix. I'm not sure if we should use the full version of git, or the regular one.
