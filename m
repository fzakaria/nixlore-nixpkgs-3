From: "zzamboni" <zzamboni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: fix Ruby and libffi libraries on Darwin
Date: Fri, 06 Oct 2017 19:11:17 +0000
Message-ID: <30094.c334844760@nixpkgs.nixlore.dev>
In-Reply-To: <30094@nixpkgs.nixlore.dev>
References: <30094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30094#issuecomment-334844760
X-GitHub-Login: zzamboni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 not sure, but some of the statements in the package (e.g. those linking `.so` files) are very Linux-specific. My question would be if it's necessary at all to replace/link those files (in any platform) instead of using the files bundled with the package.
