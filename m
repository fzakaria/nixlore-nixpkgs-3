From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify broken
Date: Sat, 24 Nov 2012 19:39:10 +0000
Message-ID: <195.c10682788@nixpkgs.nixlore.dev>
In-Reply-To: <195@nixpkgs.nixlore.dev>
References: <195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195#issuecomment-10682788
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting LD_LIBRARY_PATH does help indeed. Why doesn't it suffice to set rpath with patchelf? nss's lib directory is set by rpath as this is reported by readelf -d.
