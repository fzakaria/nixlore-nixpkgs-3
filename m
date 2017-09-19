From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: Fix darwin build
Date: Tue, 19 Sep 2017 06:38:30 +0000
Message-ID: <29254.c330444082@nixpkgs.nixlore.dev>
In-Reply-To: <29254@nixpkgs.nixlore.dev>
References: <29254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29254#issuecomment-330444082
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. While this is unfortunate, I suppose it's quite likely that my patch wasn't that helpful after all. Valgrind probably has good reasons to do things differently for 10.12. I guess instead I should have tried bumping the xnu version as this is something I could actually test on my 10.11 system
