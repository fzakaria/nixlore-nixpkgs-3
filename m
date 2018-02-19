From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift: 3.1.1 -> 4.0.3
Date: Mon, 19 Feb 2018 10:58:45 +0000
Message-ID: <34893.c366655537@nixpkgs.nixlore.dev>
In-Reply-To: <34893@nixpkgs.nixlore.dev>
References: <34893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34893#issuecomment-366655537
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill `ar` is pointing to `binutils-wrapper` package while it doesn't contains `ar`. The link should point to `binutils`.
