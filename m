From: "evhan" <evhan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chicken: fix egg installation by preserving compiled libdir
Date: Sun, 27 Jan 2019 00:03:08 +0000
Message-ID: <54109.c457876916@nixpkgs.nixlore.dev>
In-Reply-To: <54109@nixpkgs.nixlore.dev>
References: <54109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54109#issuecomment-457876916
X-GitHub-Login: evhan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the set of commands to reproduce the error you fixed?

Running `chicken-install -sudo -test srfi-13` with the `chicken` package installed will reproduce the example above, so I guess `nix-shell -p chicken --run "chicken-install -sudo -test srfi-13"` will do.
