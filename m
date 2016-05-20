From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: wrap mysqld with --basedir
Date: Fri, 20 May 2016 13:27:28 +0000
Message-ID: <15421.c220605181@nixpkgs.nixlore.dev>
In-Reply-To: <15421@nixpkgs.nixlore.dev>
References: <15421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15421#issuecomment-220605181
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, yes, there would be some advantages, but I don't think this particular thread was touching this feature that seems not near being implemented in nix. (And I'm personally not convinced the added complexity in nix would be worth it; it seems much easier to e.g. create symlink trees for requested subsets of files.)
