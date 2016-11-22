From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl: 2.2.4 -> 2.3.1
Date: Tue, 22 Nov 2016 02:21:49 +0000
Message-ID: <11196.c262129295@nixpkgs.nixlore.dev>
In-Reply-To: <11196@nixpkgs.nixlore.dev>
References: <11196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11196#issuecomment-262129295
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spacekitteh We're using libressl instead of openssl and have backported build fixes upstream. Most packages will work but some like stunnel still need openssl. We have some overrides for those but can't really get those upstream.
