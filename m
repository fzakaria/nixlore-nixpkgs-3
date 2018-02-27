From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] a52dec: add -fPIC to CFLAGS
Date: Tue, 27 Feb 2018 20:09:35 +0000
Message-ID: <35895.c369009760@nixpkgs.nixlore.dev>
In-Reply-To: <35895@nixpkgs.nixlore.dev>
References: <35895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35895#issuecomment-369009760
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, `overrideDerivation` can set `CFLAGS` directly.
