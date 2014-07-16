From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mousepad segfault
Date: Wed, 16 Jul 2014 10:26:55 +0000
Message-ID: <3296.c49147197@nixpkgs.nixlore.dev>
In-Reply-To: <3296@nixpkgs.nixlore.dev>
References: <3296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3296#issuecomment-49147197
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting no segfaults on plain mousepad run, but that could be because I have no gtksourceview stuff installed. If mouspad tries looking around and loading incompatible modules, it might be a problem. Note that xfce is still gtk2-only (all stable upstream releases).
