From: "mkgvt" <mkgvt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] file-rename: removed redundant packaging
Date: Fri, 12 Apr 2019 12:44:08 +0000
Message-ID: <57866.c482560414@nixpkgs.nixlore.dev>
In-Reply-To: <57866@nixpkgs.nixlore.dev>
References: <57866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57866#issuecomment-482560414
X-GitHub-Login: mkgvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>
>
> I see the problem. I forgot to remove "rename = callPackage
../tools/misc/rename { };" from pkgs/top-level/all-packages.nix. I can do
that. What I don't know how to do is to amend the PR in github with that
change in it. Pointers to documentation?
