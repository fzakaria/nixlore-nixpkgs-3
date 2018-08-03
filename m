From: "galaxite" <galaxite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia Driver Failure on GeForce GTX 1050 Ti
Date: Fri, 03 Aug 2018 14:28:37 +0000
Message-ID: <44284.c410271020@nixpkgs.nixlore.dev>
In-Reply-To: <44284@nixpkgs.nixlore.dev>
References: <44284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44284#issuecomment-410271020
X-GitHub-Login: galaxite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eadwu That worked perfectly! Just one last question before I close the issue, installing individual packages with this kind of local setup would entail something like `nix-env -f /home/[my name]/nixpkgs -iA nixos.[package]` right?
