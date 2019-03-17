From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildGoModule: backport the new Go infrastructure to release 19.03
Date: Sun, 17 Mar 2019 16:43:56 +0000
Message-ID: <57805.c473683001@nixpkgs.nixlore.dev>
In-Reply-To: <57805@nixpkgs.nixlore.dev>
References: <57805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57805#issuecomment-473683001
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why would we need to backport this? It's a breaking change that AFAIU doesn't fix any major functionality or security bugs.
