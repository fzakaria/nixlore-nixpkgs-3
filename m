From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvswitch: fix cross-compilation
Date: Mon, 08 Jun 2020 14:16:33 +0000
Message-ID: <68895.c640644701@nixpkgs.nixlore.dev>
In-Reply-To: <68895@nixpkgs.nixlore.dev>
References: <68895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68895#issuecomment-640644701
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I missed this for the better part of a year :scream:!

It's a clever fix, but I am wary of using splicing explicitly like this as it's such an ugly mechanism with so many problems. Can you rewrite this with an explicit `buildPackages.openssl`?
