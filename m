From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] KDE Plasma 5.7 and KDE Frameworks 5.24
Date: Tue, 12 Jul 2016 12:37:26 +0000
Message-ID: <16838.c232034357@nixpkgs.nixlore.dev>
In-Reply-To: <16838@nixpkgs.nixlore.dev>
References: <16838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16838#issuecomment-232034357
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a bug in Ark which prevents it from starting in Plasma 5.7. Until Applications 16.04.3 is released, we will have to backport [this patch](https://quickgit.kde.org/?p=ark.git&a=commitdiff&h=132743e572fb7550cbfbbe8db848f2a28a0001cb).
