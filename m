From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cython: build on 32-bit ARM
Date: Mon, 22 May 2017 02:18:14 +0000
Message-ID: <25981.c302983325@nixpkgs.nixlore.dev>
In-Reply-To: <25981@nixpkgs.nixlore.dev>
References: <25981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25981#issuecomment-302983325
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe just applying this patch works as well:

https://github.com/cython/cython/commit/d92a718a26c9354fbf35f31a17de5c069865a447.patch

It should be included in the next release.
