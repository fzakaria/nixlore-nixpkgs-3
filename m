From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: add the strongswan-swanctl service
Date: Tue, 27 Feb 2018 23:57:10 +0000
Message-ID: <27958.c369070603@nixpkgs.nixlore.dev>
In-Reply-To: <27958@nixpkgs.nixlore.dev>
References: <27958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27958#issuecomment-369070603
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can see the value in having a more structured representation of configuration but I can also see how others might think that it unduly clutters the option namespace and documentation. Perhaps we can split up the options from the core change of moving from `ipsec` to `swanctl` so these can be discussed in isolation?
