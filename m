From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] new package: passlib
Date: Sun, 22 Feb 2015 13:02:31 +0000
Message-ID: <6494.c75434478@nixpkgs.nixlore.dev>
In-Reply-To: <6494@nixpkgs.nixlore.dev>
References: <6494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6494#issuecomment-75434478
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@psibi it looks like the pypy tests are failing. Are you able to run the command that fails locally?:
`nix-build -A python34Packages.passlib -A python33Packages.passlib -A python27Packages.passlib -A pypyPackages.passlib /path/to/nixpkgs`
