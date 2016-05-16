From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel security: set nx bit on module ro segments.
Date: Mon, 16 May 2016 23:32:59 +0000
Message-ID: <4757.c219579074@nixpkgs.nixlore.dev>
In-Reply-To: <4757@nixpkgs.nixlore.dev>
References: <4757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4757#issuecomment-219579074
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done some research and it seems that both systemtap and dtrace are not affected by this option. As all major Linux distributions seem to enable this I'm doing some testing and am going to merge this.
