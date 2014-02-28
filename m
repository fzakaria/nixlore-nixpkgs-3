From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc-2.18 should not look up /etc/ld.so.preload
Date: Fri, 28 Feb 2014 18:30:40 +0000
Message-ID: <1788.c36379943@nixpkgs.nixlore.dev>
In-Reply-To: <1788@nixpkgs.nixlore.dev>
References: <1788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1788#issuecomment-36379943
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed the updated patch to glibc-2.19. I guess the reason for PREFIX was that ld.so.cache was solved the same way (but having that kind of global cache seems completely useless, whereas preloading still makes sense).
