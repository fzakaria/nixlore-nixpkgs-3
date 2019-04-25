From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.mutter328: backport changes from 3.32
Date: Thu, 25 Apr 2019 15:19:34 +0000
Message-ID: <60210.c486718478@nixpkgs.nixlore.dev>
In-Reply-To: <60210@nixpkgs.nixlore.dev>
References: <60210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60210#issuecomment-486718478
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I haven't experienced said segfault here in NixOS

Packages that use of mutter328 shouldn't have access to `mutter-3.32`'s schema, so this shouldn't be any problem for us really.

If the patches doesn't bring any extra functionality we shouldn't really need them TBH, but it doesn't hurt ofc. to pull them in.
