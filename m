From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redshift, xarchiver: add hicolor-icon-theme to buildInputs
Date: Wed, 28 Feb 2018 20:12:17 +0000
Message-ID: <36137.c369367559@nixpkgs.nixlore.dev>
In-Reply-To: <36137@nixpkgs.nixlore.dev>
References: <36137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36137#issuecomment-369367559
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think dependency is better (more declarative) than a manual deletion of the cache file. The hook is not unrelated to `hicolor-icon-theme` after all.
