From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wine && mumble -- Fixes for post multiple-output issues
Date: Sun, 17 Apr 2016 16:19:22 +0000
Message-ID: <14776.c211051103@nixpkgs.nixlore.dev>
In-Reply-To: <14776@nixpkgs.nixlore.dev>
References: <14776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14776#issuecomment-211051103
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar wine really need to patch  WINE_CHECK_SONAME macro in aclocal.m4, to detect full absolute paths. This make trick with RPATH unneeded at all
