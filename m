From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xfce: add update script
Date: Mon, 13 Apr 2020 22:11:53 +0000
Message-ID: <84292.c613122729@nixpkgs.nixlore.dev>
In-Reply-To: <84292@nixpkgs.nixlore.dev>
References: <84292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84292#issuecomment-613122729
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With this changes one can use `nix-shell maintainers/scripts/update.nix --argstr path xfce` to update the Xfce packages in nixpkgs.
> 
> Besides changing the nix expressions, it will output the file `update-git-commits.txt` with information about the available versions upstream, and the git commands to commit the changes.
> $ cat update-git-commits.txt
> 

Would you want to add that file to git's ignores?
