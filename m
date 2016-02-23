From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] update bitcoin-xt and add bitcoin-classic
Date: Tue, 23 Feb 2016 23:25:39 +0000
Message-ID: <12706.c187962803@nixpkgs.nixlore.dev>
In-Reply-To: <12706@nixpkgs.nixlore.dev>
References: <12706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12706#issuecomment-187962803
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jefdaj do you need help with git shenanigans ?  Basically run `git rebase -i origin/master` and then you can squash all the commits into one. Then I would `git reset HEAD^` and then commit the update and the new packages separately. `git add path/to/bitcoin-xt` and then `git commit -m "bitcoin-xt: 0.11A -> 0.11D"` and then add the rest and `git commit -m "bitcoin-classic: init at 0.11.2.cl1.b1"`
