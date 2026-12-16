From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: keras
Date: Wed, 16 Dec 2026 13:18:57 +0000
Message-ID: <602552.c7772071487@nixpkgs.nixlore.dev>
In-Reply-To: <602552@nixpkgs.nixlore.dev>
References: <602552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/602552#issuecomment-7772071487
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(on master 379c7cf4d18b) I get FPE fails on my i5-13500T and on my Core Ultra 7 265K systems, but it successfully builds using my i5-1145G7 laptop. Is it possible that there is a bug with fp computation on intel big/little hosts that is breaking these tests?
