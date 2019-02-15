From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.dconf: fix build on Darwin
Date: Fri, 15 Feb 2019 23:25:06 +0000
Message-ID: <55800.c464244758@nixpkgs.nixlore.dev>
In-Reply-To: <55800@nixpkgs.nixlore.dev>
References: <55800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55800#issuecomment-464244758
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think gating the patch will work in this case. Having `patches = null` changes the hash, it's not the same as not having `patches` at all unfortunately (might be some way around this?).
