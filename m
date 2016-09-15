From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildImage: fix add / to end of source cp to resolve any softlinks
Date: Thu, 15 Sep 2016 13:21:55 +0000
Message-ID: <18426.c247326139@nixpkgs.nixlore.dev>
In-Reply-To: <18426@nixpkgs.nixlore.dev>
References: <18426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18426#issuecomment-247326139
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've been using `symlinkJoin` to work around this problem. It seems like adding `/` would stop some things from being copied though.
