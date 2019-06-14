From: "luispedro" <luispedro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] blast: init at 2.10.0
Date: Fri, 14 Jun 2019 01:40:43 +0000
Message-ID: <61430.c501936610@nixpkgs.nixlore.dev>
In-Reply-To: <61430@nixpkgs.nixlore.dev>
References: <61430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61430#issuecomment-501936610
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't aware of the older PR.

Given the centrality of BLAST in the field and the fact that it's a very stable tool, I think it's best to have something accepted even if it is not always as up to date (for the non-bioinformaticians: it's best to have a 2-year old version of `grep` that none at all).

I personally don't care if it's the older version in #33961 (although maybe that one should have some of the `postInstall` steps here) or this one.
