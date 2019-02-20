From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python: package set updates before branch-off
Date: Wed, 20 Feb 2019 17:25:54 +0000
Message-ID: <55757.c465675694@nixpkgs.nixlore.dev>
In-Reply-To: <55757@nixpkgs.nixlore.dev>
References: <55757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55757#issuecomment-465675694
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have an idea how to solve that `jaraco_collections` and `jaraco_text` now depend on each other? If not, we can remove them if @fpletz and @globin agree to remove IRC support from `errbot`. Otherwise, I suggest they open an upstream issue about this problem.
