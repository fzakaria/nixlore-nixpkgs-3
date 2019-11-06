From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: no xfburn on nixos 1909 (marked as broken)
Date: Wed, 06 Nov 2019 19:57:28 +0000
Message-ID: <72924.c550475544@nixpkgs.nixlore.dev>
In-Reply-To: <72924@nixpkgs.nixlore.dev>
References: <72924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72924#issuecomment-550475544
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xfce packages are wrapped in xfce attribute
and the usual packageOverrides does not work

is there a way to override xfce4-14.xfburn package?

is the a way to define new xfce package without having it inside nixpkgs?
