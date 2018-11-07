From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox-esr-60: 60.2.2 -> 60.3.0 [critical security fixes]
Date: Wed, 07 Nov 2018 12:58:58 +0000
Message-ID: <49690.c436614677@nixpkgs.nixlore.dev>
In-Reply-To: <49690@nixpkgs.nixlore.dev>
References: <49690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49690#issuecomment-436614677
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x86_64-linux seems fine, i686-linux is still building. I am dropping the skia patch from aarch64 that should fix the build.
