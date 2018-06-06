From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (WIP) terminfo-extra: init
Date: Wed, 06 Jun 2018 08:16:00 +0000
Message-ID: <41544.c394983137@nixpkgs.nixlore.dev>
In-Reply-To: <41544@nixpkgs.nixlore.dev>
References: <41544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41544#issuecomment-394983137
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tilpner suggested on IRC that this could accept any number of terminals as an argument and search their sources for terminfo definitions. I'm not sure there's a good heuristic we can use to find them, as searching the source trees for `*.info` may include GNU info pages.
