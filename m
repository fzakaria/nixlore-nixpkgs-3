From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc python: advise against withPackages
Date: Sat, 01 Apr 2017 18:43:29 +0000
Message-ID: <24537.c290939170@nixpkgs.nixlore.dev>
In-Reply-To: <24537@nixpkgs.nixlore.dev>
References: <24537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24537#issuecomment-290939170
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh yes that is why I was suggesting to ignore them only in the case of identical contents. But turns out that this is not enough for namespace packages, so I guess this can't really be fixed. 

This is a deficit in the python 2 packaging approach, it is good that nix gives an error here and does not blindly allow a package to override the files of another package. It is similar to a merge conflict: there is sometimes no automatic solution to it, manual intervention is required.
