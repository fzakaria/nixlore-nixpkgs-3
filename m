From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Added Numix/Numix-Circle icon theme and Numix GTK theme
Date: Thu, 05 Mar 2015 07:48:59 +0000
Message-ID: <6654.c77320724@nixpkgs.nixlore.dev>
In-Reply-To: <6654@nixpkgs.nixlore.dev>
References: <6654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6654#issuecomment-77320724
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oops, these should be installed into `$out/share` instead of `$out/usr/share`,
and commit rev shouldn't used as package version (it break update).

I have pushed fixes.
