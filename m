From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam unable to detect OS (NixOS)
Date: Thu, 27 Jun 2019 04:09:13 +0000
Message-ID: <63839.c506148695@nixpkgs.nixlore.dev>
In-Reply-To: <63839@nixpkgs.nixlore.dev>
References: <63839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63839#issuecomment-506148695
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS isn't configured to have `/etc/lsb-release`. Kinda surprised they don't fallback to `lsb_release` in favor of
`/etc/os-release`.
