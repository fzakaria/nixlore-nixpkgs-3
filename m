From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bdf2psf: 1.147 -> 1.148
Date: Mon, 19 Sep 2016 06:21:27 +0000
Message-ID: <18752.c247918099@nixpkgs.nixlore.dev>
In-Reply-To: <18752@nixpkgs.nixlore.dev>
References: <18752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18752#issuecomment-247918099
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is reproducible locally with nox-review. However, it is really unrelated to the patch.

I've tested `bdf2psf` and `gohufont` (which is the only package that uses `bdf2psf`) - they all build fine.
