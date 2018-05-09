From: "eternaleye" <eternaleye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Always cross compile
Date: Wed, 09 May 2018 15:14:48 +0000
Message-ID: <21471.c387773848@nixpkgs.nixlore.dev>
In-Reply-To: <21471@nixpkgs.nixlore.dev>
References: <21471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21471#issuecomment-387773848
X-GitHub-Login: eternaleye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This](https://git.exherbo.org/paludis/paludis.git/diff/paludis/repositories/e/ebuild/exheres-0/src_test.bash?h=cross&id=bfab9490c76d6c3f136cb58640f3f713aac2e991) is the relevant bit, but is overconservative - it just [checks for build == host (build == run)](https://git.exherbo.org/paludis/paludis.git/diff/paludis/repositories/e/ebuild/exheres-0/build_functions.bash?h=cross&id=bfab9490c76d6c3f136cb58640f3f713aac2e991); though it misnames 'host'/'run' as 'target'.
