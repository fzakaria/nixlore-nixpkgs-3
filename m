From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: 6.0-20170729 -> 6.0-20170902
Date: Thu, 07 Sep 2017 11:02:06 +0000
Message-ID: <29065.c327767133@nixpkgs.nixlore.dev>
In-Reply-To: <29065@nixpkgs.nixlore.dev>
References: <29065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29065#issuecomment-327767133
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On staging this was actually done already by @peltz fea02e30.

Note: this bump probably solves some security issues as well: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=873746  EDIT: I can only see DOS attacks on ncurses, so that doesn't sound that bad...
