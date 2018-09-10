From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Unquote most URLs
Date: Mon, 10 Sep 2018 05:29:33 +0000
Message-ID: <46378.c419791292@nixpkgs.nixlore.dev>
In-Reply-To: <46378@nixpkgs.nixlore.dev>
References: <46378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46378#issuecomment-419791292
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And we do need quoted URLs for `src` handling (putting `${version}` inside the URL string is a good idea from the point of view of avoiding sily mistakes), so full unification means either quoted URLs or rejecting useful tools.
