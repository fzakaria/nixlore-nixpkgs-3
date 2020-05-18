From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffsend: 0.2.61 -> 0.2.64
Date: Mon, 18 May 2020 19:06:35 +0000
Message-ID: <88063.c630380134@nixpkgs.nixlore.dev>
In-Reply-To: <88063@nixpkgs.nixlore.dev>
References: <88063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88063#issuecomment-630380134
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could also opt to enable a feature that restores direct usage of openssl everywhere (default now is to use ring instead), but I don't see any benefit to doing that.
