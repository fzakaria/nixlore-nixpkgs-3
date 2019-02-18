From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aspell: add all missing official dictionaries
Date: Mon, 18 Feb 2019 15:40:53 +0000
Message-ID: <53143.c464780136@nixpkgs.nixlore.dev>
In-Reply-To: <53143@nixpkgs.nixlore.dev>
References: <53143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53143#issuecomment-464780136
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review.

Changed from FTP to HTTPS since apparently they are [going to disable FTP at some unspecified time anyway](https://ftp.gnu.org/README), adjusted the regexp, changed from `nix` to `nix-instantiate` and fixed the `meta` thing.
