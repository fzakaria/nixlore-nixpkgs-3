From: "kdeldycke" <kdeldycke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.extra-platforms: 14.0.1 -> 15.1.0
Date: Tue, 29 Dec 2026 16:58:22 +0000
Message-ID: <605972.c8193101693@nixpkgs.nixlore.dev>
In-Reply-To: <605972@nixpkgs.nixlore.dev>
References: <605972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605972#issuecomment-8193101693
X-GitHub-Login: kdeldycke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested `15.1.0` in a local aarch64-linux build: the test suite passes on Python 3.13 and 3.14. The package evaluates with no warning and `nixfmt` passes.
