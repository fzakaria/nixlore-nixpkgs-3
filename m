From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 18.09: Stable nvidia drivers not compatible with RTX 2070
Date: Fri, 29 Mar 2019 23:33:13 +0000
Message-ID: <51768.c478179650@nixpkgs.nixlore.dev>
In-Reply-To: <51768@nixpkgs.nixlore.dev>
References: <51768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51768#issuecomment-478179650
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The branch `release-18.09`'s kernel version for `linuxPackages_latest` isn't in sync with `master`. Might be better to explicitly use `linuxPackages_4_19`.
