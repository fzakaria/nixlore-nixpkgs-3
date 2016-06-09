From: "rushmorem" <rushmorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Rework goPackages
Date: Thu, 09 Jun 2016 12:48:16 +0000
Message-ID: <16017.c224884182@nixpkgs.nixlore.dev>
In-Reply-To: <16017@nixpkgs.nixlore.dev>
References: <16017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16017#issuecomment-224884182
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kamilchm I don't think reverting `git-lfs` will fix this. Last time I checked `go-1.5` itself was broken. I don't know if it has been fixed yet. [As you can see on Hydra](http://hydra.nixos.org/job/nixpkgs/trunk/git-lfs.x86_64-linux), `git-lfs` was broken on `go1.5` as well.
