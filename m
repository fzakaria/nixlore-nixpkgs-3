From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] unbound 1.5.10 -> 1.6.0
Date: Mon, 27 Feb 2017 16:20:38 +0000
Message-ID: <21526.c282768571@nixpkgs.nixlore.dev>
In-Reply-To: <21526@nixpkgs.nixlore.dev>
References: <21526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21526#issuecomment-282768571
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, well, it's not so easy as I imagined. The library would probably have to be built separately, and whole unbound seemingly needs more than nettle (libssl.so again on Debian).
