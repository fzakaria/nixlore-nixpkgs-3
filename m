From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python{2,3}Packages.pytest-repeat: fix build
Date: Fri, 04 Jan 2019 01:00:35 +0000
Message-ID: <53360.c451326701@nixpkgs.nixlore.dev>
In-Reply-To: <53360@nixpkgs.nixlore.dev>
References: <53360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53360#issuecomment-451326701
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for the hint! I guess I missed that since the patch with the previous hash was already in my local store after obtaining the sha sum via `nix-prefetch-url`. I should switch back to simply altering the hash and using the hash, the broken `nix-build` provides me then :smile:
