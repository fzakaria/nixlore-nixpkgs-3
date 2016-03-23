From: "jefdaj" <jefdaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] r-modules: update CRAN, add Bioconductor data packages
Date: Wed, 23 Mar 2016 15:17:49 +0000
Message-ID: <14144.c200390029@nixpkgs.nixlore.dev>
In-Reply-To: <14144@nixpkgs.nixlore.dev>
References: <14144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14144#issuecomment-200390029
X-GitHub-Login: jefdaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like they're all of the form "Package ‘r-packagename’ in ‘/nix/store...’ is marked as broken, refusing to evaluate."? I'll see how many I can get rid of. A lot may just depend on a few of the base Bioconductor packages like `Biostrings`. How do I test whether each package will evaluate? So far I've just been testing whether they build successfully but that takes a lot longer so I haven't done the whole set.
