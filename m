From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kodi v18 with InputStream Adaptive
Date: Sun, 14 Apr 2019 22:14:11 +0000
Message-ID: <49445.c483062860@nixpkgs.nixlore.dev>
In-Reply-To: <49445@nixpkgs.nixlore.dev>
References: <49445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49445#issuecomment-483062860
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cpages I found an issue with `inputstream-adaptive` when I tried to load the Netflix plugin.
> Error Contents: No module named Cryptodome.Random

Looks like `python2Packages.pycryptodomex` is required.
