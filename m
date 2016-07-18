From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qrupdate: fix installation (darwin)
Date: Mon, 18 Jul 2016 18:49:17 +0000
Message-ID: <16965.c233421922@nixpkgs.nixlore.dev>
In-Reply-To: <16965@nixpkgs.nixlore.dev>
References: <16965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16965#issuecomment-233421922
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the `libgd` PRs are pretty disorganized. I have a fix floating around in a [gist](https://gist.github.com/acowley/76c4c5596184d71187f571fa2771deb7). Darwin PRs can be hard, and this should be a temporary situation with `gd`, so I don't know what the right move is with that.
