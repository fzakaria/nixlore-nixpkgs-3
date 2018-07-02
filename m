From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mouse not configurable on plasma 5.13
Date: Mon, 02 Jul 2018 08:14:05 +0000
Message-ID: <42548.c401706818@nixpkgs.nixlore.dev>
In-Reply-To: <42548@nixpkgs.nixlore.dev>
References: <42548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42548#issuecomment-401706818
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you maybe do a `strace` so that we see which shared library is not found? Or maybe already `ldd` reveals which is missing.
