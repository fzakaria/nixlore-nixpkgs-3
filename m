From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs performance regression
Date: Wed, 18 Mar 2015 01:01:21 +0000
Message-ID: <3594.c82662096@nixpkgs.nixlore.dev>
In-Reply-To: <3594@nixpkgs.nixlore.dev>
References: <3594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3594#issuecomment-82662096
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How can i test performance issues, i was trying to fix this today, i don't have 8GB of ram to try to evaluate everything. If i do `nix-env -f default.nix -i nodejs-bower-1.3.12` i don't get any GC errors. I would like someone to help me debug the problem, not just revert some commits and then break a lot of packages. I will try to debug this tomorrow on 32G server, i have to install nix there first.
