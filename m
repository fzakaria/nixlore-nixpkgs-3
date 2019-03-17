From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildGoModule: backport the new Go infrastructure to release 19.03
Date: Sun, 17 Mar 2019 17:07:19 +0000
Message-ID: <57805.c473685135@nixpkgs.nixlore.dev>
In-Reply-To: <57805@nixpkgs.nixlore.dev>
References: <57805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57805#issuecomment-473685135
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann it's not a breaking change, but instead a new feature. It does make packaging Go modules a lot easier than it currently is. The legacy `buildGoPackage` remains unchanged.
