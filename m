From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linkchecker: 9.3.1 -> 9.4.0
Date: Wed, 24 Jul 2019 07:09:10 +0000
Message-ID: <65294.c514509155@nixpkgs.nixlore.dev>
In-Reply-To: <65294@nixpkgs.nixlore.dev>
References: <65294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65294#issuecomment-514509155
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Early in the review, we changed `pythonPath` to `propagatedBuildInputs`. I just noticed that [in the previous commit](https://github.com/steshaw/nixpkgs/commit/361e9185c83166b44419e05e75fc8473875df6ea#diff-484d6b0899e99c0337042427750ecf75), this change was reversed because a of bad interaction with `python3`...
> 
> It builds either way for me. Just not sure how to check if I'm breaking `python3`.

The motivation for that change was ill informed, https://github.com/NixOS/nixpkgs/pull/60929#issuecomment-489589372 if I was present I would have reverted it.
