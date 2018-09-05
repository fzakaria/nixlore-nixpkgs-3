From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build pytorch
Date: Wed, 05 Sep 2018 16:57:03 +0000
Message-ID: <46032.c418803881@nixpkgs.nixlore.dev>
In-Reply-To: <46032@nixpkgs.nixlore.dev>
References: <46032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46032#issuecomment-418803881
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@akamaus if you submit PR please run through shellcheck first (`shellcheck -s bash ..`).

@jyp  OK with the @akamaus fix if it unblocks both of you. I'd need more time to understand how this broke in the first place and would probably arrive with a similar solution.
