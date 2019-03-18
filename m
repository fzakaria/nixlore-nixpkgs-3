From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix cairocffi build
Date: Mon, 18 Mar 2019 05:51:32 +0000
Message-ID: <56839.c473778862@nixpkgs.nixlore.dev>
In-Reply-To: <56839@nixpkgs.nixlore.dev>
References: <56839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56839#issuecomment-473778862
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kamilchm Sorry for messing that up. An easy way to make it work would be to use three files: `default.nix` and `0_9.nix`, which both call `common.nix`. I'll make the change once I have time for it.
