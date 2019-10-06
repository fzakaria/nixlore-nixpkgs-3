From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: Update CRAN and bioconductor packages
Date: Sun, 06 Oct 2019 09:47:52 +0000
Message-ID: <70460.c538729117@nixpkgs.nixlore.dev>
In-Reply-To: <70460@nixpkgs.nixlore.dev>
References: <70460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70460#issuecomment-538729117
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are 2000+ newly broken packages after this update. :-(

I added aedf9aa6ccbdc0ef8efc11c8e1468f36820f4526 to the `r-updates` branch. That should fix some of them. But it's probably a good idea to fix some more pivotal packages before we merge.
