From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.webkitgtk: 2.20.3 -> 2.20.4
Date: Wed, 08 Aug 2018 08:39:37 +0000
Message-ID: <44678.c411331850@nixpkgs.nixlore.dev>
In-Reply-To: <44678@nixpkgs.nixlore.dev>
References: <44678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44678#issuecomment-411331850
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `postConfigure` can be removed now, 2.20.4 fixed the issue: https://webkitgtk.org/2018/08/06/webkitgtk2.20.4-released.html

cc @ryantm is it easy to make small mods to these PRs, or should I create a new one?
