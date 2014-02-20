From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium-libpdf and pepper-flash support
Date: Thu, 20 Feb 2014 00:50:55 +0000
Message-ID: <1733.c35570742@nixpkgs.nixlore.dev>
In-Reply-To: <1733@nixpkgs.nixlore.dev>
References: <1733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1733#issuecomment-35570742
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've now completed the steps I mentioned (except for adding pepper flash).
You can see my take here: wizeman/nixpkgs@ff1ee3e06147379ae1c71f3a5ea7d2465159716c

Notably, update.sh is not caching the sha256 hashes of the RPMs, it always downloads them.
My next step is to add pepper flash.
