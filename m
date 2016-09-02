From: "adevress" <adevress@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: fix libtool issue #18147 by stripping libtool *.la files
Date: Fri, 02 Sep 2016 19:20:38 +0000
Message-ID: <18148.c244465180@nixpkgs.nixlore.dev>
In-Reply-To: <18148@nixpkgs.nixlore.dev>
References: <18148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18148#issuecomment-244465180
X-GitHub-Login: adevress
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I agree.
little point on that: that would be great if Nix automatically strip them by default during the fixup phase. Most Linux distribution ( in fact all the ones I know ) do it by default.
