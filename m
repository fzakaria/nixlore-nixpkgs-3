From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: 2.8.0 -> 2.9.0
Date: Mon, 07 May 2018 17:48:57 +0000
Message-ID: <40076.c387146845@nixpkgs.nixlore.dev>
In-Reply-To: <40076@nixpkgs.nixlore.dev>
References: <40076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40076#issuecomment-387146845
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this invalidates the Darwin patch:

https://hydra.nixos.org/build/73716288

Does it look safe to remove?
