From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] icedtea_web: 1.7.1 -> 1.7.2 (plus CVE patches)
Date: Tue, 13 Aug 2019 21:00:43 +0000
Message-ID: <66444.c521007318@nixpkgs.nixlore.dev>
In-Reply-To: <66444@nixpkgs.nixlore.dev>
References: <66444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66444#issuecomment-521007318
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > but I still think we shouldn't have such a large patch in nixpkgs for practical reasons.
> 
> I'm not sure I understand. I have removed the blobs from the patch, so it shouldn't be too big. It should include just the code changes.
> 
> ```shell
> $ du -sh pkgs/development/compilers/icedtea-web/cve-fixes.patch
> 48K     pkgs/development/compilers/icedtea-web/cve-fixes.patch
> ```
> 
> Am I missing something?

Yes, we have a guideline to try our best to fetch patches from remote places and not keep them in nixpkgs. I personally support this since it keeps nixpkgs much smaller.
