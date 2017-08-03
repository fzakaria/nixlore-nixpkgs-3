From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsWithPackages broken in master
Date: Thu, 03 Aug 2017 22:59:46 +0000
Message-ID: <27873.c320112196@nixpkgs.nixlore.dev>
In-Reply-To: <27873@nixpkgs.nixlore.dev>
References: <27873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27873#issuecomment-320112196
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice work @mdorman! Luckily findInputs isn't used too much in nixpkgs:

https://github.com/NixOS/nixpkgs/search?q=findinputs
