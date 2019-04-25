From: "GRBurst" <GRBurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonmail-bridge 1.1.3-1 goroutine abort on main start
Date: Thu, 25 Apr 2019 13:24:30 +0000
Message-ID: <60079.c486671123@nixpkgs.nixlore.dev>
In-Reply-To: <60079@nixpkgs.nixlore.dev>
References: <60079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60079#issuecomment-486671123
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

could you try the following:
- clone https://github.com/GRBurst/nixpkgs.git using git, lets say into "nixpkgs-protonmail"
- `cd nixpkgs-protonmail`
- `git checkout protonmail-bridge`
- `nix-env -i protonmail-bridge -f .`
- try to run `protonmail-bridge` again
