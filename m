From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: 1.45 -> 1.46
Date: Mon, 11 Feb 2019 00:41:21 +0000
Message-ID: <55476.c462197089@nixpkgs.nixlore.dev>
In-Reply-To: <55476@nixpkgs.nixlore.dev>
References: <55476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55476#issuecomment-462197089
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda That error looks to be addressed here: https://github.com/ncw/rclone/issues/2964 Presumably we can just use the included patch if he doesn't release a new version soon.

Other than that this PR looks fine to me. I've tested briefly with my google drive encrypted mount.
