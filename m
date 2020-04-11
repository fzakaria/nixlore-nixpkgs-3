From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hydra: wrap systemPackages with hydra envvars
Date: Sat, 11 Apr 2020 12:51:10 +0000
Message-ID: <84977.c612414372@nixpkgs.nixlore.dev>
In-Reply-To: <84977@nixpkgs.nixlore.dev>
References: <84977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84977#issuecomment-612414372
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ehmry thanks for your PR! Unfortunately I had to close it since this is a duplicate of #82507 which is also a bit nicer since it uses buildEnv rather than fixing duplications with `meta.priority`.

I'm very sorry I forgot about this PR and you fixed the issue yourself!
