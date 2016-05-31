From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libpipeline fails to build on OSX
Date: Tue, 31 May 2016 02:19:52 +0000
Message-ID: <15694.c222578505@nixpkgs.nixlore.dev>
In-Reply-To: <15694@nixpkgs.nixlore.dev>
References: <15694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15694#issuecomment-222578505
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, so I think we'll have to apply something like [this patch (which was never accepted upstream)](https://lists.gnu.org/archive/html/bug-gnulib/2015-02/msg00079.html) to anything that uses gnulib, and ideally lobby to fix it upstream. Anyone wanna email the list and see if they can revive interest?
