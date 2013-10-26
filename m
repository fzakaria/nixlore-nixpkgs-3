From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sup: update to latest version
Date: Sat, 26 Oct 2013 22:16:18 +0000
Message-ID: <1071.c27157019@nixpkgs.nixlore.dev>
In-Reply-To: <1071@nixpkgs.nixlore.dev>
References: <1071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1071#issuecomment-27157019
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor: Thanks for the heads up. I had overridden the `ruby` package to include `cursesSupport = true` in my config.nix. I've fixed that in the sup package now.

@Phreedom: Thanks. That was unnecessary. Fixed.
