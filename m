From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libupnp: 1.6.20 -> 1.6.21
Date: Tue, 20 Dec 2016 21:21:23 +0000
Message-ID: <21317.c268362984@nixpkgs.nixlore.dev>
In-Reply-To: <21317@nixpkgs.nixlore.dev>
References: <21317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21317#issuecomment-268362984
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fetching with git is far slower than fetching prebundled archives, since it's `O(all of repo history)` rather `O(requested revision)`. Having said that, I don't know if the sourceforge link is stable so we might be stuck with it.
