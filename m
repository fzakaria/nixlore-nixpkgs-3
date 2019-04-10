From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tahoe-lafs: clean up inputs
Date: Wed, 10 Apr 2019 14:59:19 +0000
Message-ID: <59231.c481727213@nixpkgs.nixlore.dev>
In-Reply-To: <59231@nixpkgs.nixlore.dev>
References: <59231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59231#issuecomment-481727213
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could that make some difference?

I wouldn't think so. I suggest you run `nix-build -A tahoe-lafs` and check if that works.
Which git revision of nixpkgs are you using?
