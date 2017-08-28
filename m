From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mxu11x0: 1.3.11 -> 1.3.11+git2017-07-13
Date: Mon, 28 Aug 2017 22:53:03 +0000
Message-ID: <28662.c325505583@nixpkgs.nixlore.dev>
In-Reply-To: <28662@nixpkgs.nixlore.dev>
References: <28662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28662#issuecomment-325505583
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please use `+git20XX-XX-XX` instead of `-1`, this otherwise makes it a pre-release per semver.
