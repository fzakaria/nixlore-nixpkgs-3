From: "yurkobb" <yurkobb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: newsboat broken in single-user mode
Date: Wed, 24 Jul 2019 09:09:10 +0000
Message-ID: <60845.c514548170@nixpkgs.nixlore.dev>
In-Reply-To: <60845@nixpkgs.nixlore.dev>
References: <60845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60845#issuecomment-514548170
X-GitHub-Login: yurkobb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, can you try also without using cache? From the `nix-env` output you posted it seems like it just used a cached build from the server.
