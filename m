From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notepadqq: use qt5's mkDerivation
Date: Sat, 10 Aug 2019 14:00:04 +0000
Message-ID: <66324.c520151267@nixpkgs.nixlore.dev>
In-Reply-To: <66324@nixpkgs.nixlore.dev>
References: <66324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66324#issuecomment-520151267
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto can you strace the binary? I ran nix-review on this exact pr and had no trouble running the binary. So I guess there is some external state involved?
