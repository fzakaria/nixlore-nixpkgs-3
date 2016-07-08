From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pandoc-crossref fails because of missing dependency: template-haskell >=2.4 && <2.11
Date: Fri, 08 Jul 2016 15:58:11 +0000
Message-ID: <16393.c231398583@nixpkgs.nixlore.dev>
In-Reply-To: <16393@nixpkgs.nixlore.dev>
References: <16393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16393#issuecomment-231398583
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, `pandoc-crossref` does not support GHC version 8.0.x. You should report that issue upstream and lobby them to release an update to fix that issue. Meanwhile, you can use the binary from the `haskell.packages.lts` package set, which shouldn't have that problem since those packages are still compiled with GHC 7.10.x.
