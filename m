From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Replace in-tree AppArmor kernel patches
Date: Wed, 18 Mar 2015 21:03:44 +0000
Message-ID: <6872.c83176040@nixpkgs.nixlore.dev>
In-Reply-To: <6872@nixpkgs.nixlore.dev>
References: <6872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6872#issuecomment-83176040
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, our Hydra/kernel configuration doesn't exactly build the slimmest little `vmlinux`, so I'm sure Hydra would appreciate not having to build the 3.2 and 3.4 kernel a ton of times.
