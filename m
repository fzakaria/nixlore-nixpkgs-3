From: "kdeldycke" <kdeldycke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.click-extra: 10.3.1 -> 10.6.0
Date: Tue, 29 Dec 2026 16:58:47 +0000
Message-ID: <605976.c8193113677@nixpkgs.nixlore.dev>
In-Reply-To: <605976@nixpkgs.nixlore.dev>
References: <605976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605976#issuecomment-8193113677
X-GitHub-Login: kdeldycke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested `10.6.0` in a local aarch64-linux build: the test suite passes on Python 3.13 and 3.14. The package evaluates with no warning and `nixfmt` passes.
