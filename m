From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: make enabling SSL port-specific
Date: Mon, 17 Jul 2017 13:22:24 +0000
Message-ID: <27426.c315753843@nixpkgs.nixlore.dev>
In-Reply-To: <27426@nixpkgs.nixlore.dev>
References: <27426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27426#issuecomment-315753843
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, but would it not be better to remain backwards-compatible by making enableSSL an alias for onlySSL? You can use `visible: false` to make it invisible https://github.com/NixOS/nixpkgs/blob/master/lib/options.nix#L21
