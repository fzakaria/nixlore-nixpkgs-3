From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.git-annex: fix darwin build
Date: Tue, 24 Dec 2019 04:46:58 +0000
Message-ID: <76342.c568651562@nixpkgs.nixlore.dev>
In-Reply-To: <76342@nixpkgs.nixlore.dev>
References: <76342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76342#issuecomment-568651562
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl Since it only affects Darwin, it is probably fine to merge into master, but we usually merge Haskell-related changes into `haskell-updates`.

----------------------------------------------------------------------------------------

This looks good to me, and it builds on darwin, so I think it is good to merge in.
