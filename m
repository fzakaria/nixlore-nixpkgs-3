From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkd: also load builtin modules
Date: Sat, 30 Sep 2017 04:44:01 +0000
Message-ID: <29768.c333283079@nixpkgs.nixlore.dev>
In-Reply-To: <29768@nixpkgs.nixlore.dev>
References: <29768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29768#issuecomment-333283079
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an off-topic comment admittedly, but neat trick with ```attrNames``` and ```readDir``` - I hadn't thought of that pattern but can easily see where that will make things much cleaner. Thanks @Mic92!
