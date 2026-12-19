From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] t3code: provide browser libraries for runtime
Date: Sat, 19 Dec 2026 18:11:00 +0000
Message-ID: <604362.c7872173008@nixpkgs.nixlore.dev>
In-Reply-To: <604362@nixpkgs.nixlore.dev>
References: <604362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604362#issuecomment-7872173008
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NIX_LD_LIBRARY_PATH helps on hosts that already have nix-ld; it doesn’t make the downloaded Chrome run on stock NixOS. We should prefer #582335 instead
