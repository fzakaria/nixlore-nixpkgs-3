From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: liblapack (and other packages) fails to build with cmake 2.8.11.2
Date: Tue, 16 Jul 2013 13:29:37 +0000
Message-ID: <762.c21041670@nixpkgs.nixlore.dev>
In-Reply-To: <762@nixpkgs.nixlore.dev>
References: <762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/762#issuecomment-21041670
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will revert the commit for now. If/when a fixed cmake is available (via patch or official release), feel free to re-revert and add the fix.
