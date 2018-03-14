From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgksu: fix build
Date: Wed, 14 Mar 2018 06:02:02 +0000
Message-ID: <36940.c372914041@nixpkgs.nixlore.dev>
In-Reply-To: <36940@nixpkgs.nixlore.dev>
References: <36940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36940#issuecomment-372914041
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not a huge fan of removing documentation so just a thought:

Have you considered using gtkdoc-mktmpl from `gnome2.gtk_doc` instead? It is probably unsure how long that will continue to be maintained thought…

If that doesn't make sense I'd be in favor of merging this.
