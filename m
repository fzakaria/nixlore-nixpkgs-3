From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Popcorn time changed their package format / download source
Date: Tue, 14 Jul 2015 19:43:59 +0000
Message-ID: <8800.c121353770@nixpkgs.nixlore.dev>
In-Reply-To: <8800@nixpkgs.nixlore.dev>
References: <8800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8800#issuecomment-121353770
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good one. It seems to be loading `nw.pak` before logging `Running without the SUID sandbox`. Not sure if that's related.
