From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] automake: 1.15 -> 1.15.1
Date: Wed, 16 Aug 2017 10:31:05 +0000
Message-ID: <28232.c322730361@nixpkgs.nixlore.dev>
In-Reply-To: <28232@nixpkgs.nixlore.dev>
References: <28232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28232#issuecomment-322730361
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hard-code automake version I think , maybe you have to patch them,  example: colord, configure.am line 12

AM_INIT_AUTOMAKE([1.9 no-dist-gzip dist-xz tar-ustar foreign])
