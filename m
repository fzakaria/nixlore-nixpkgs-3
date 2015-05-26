From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cron: hardening with Canary, PIE, Full RELRO and FORTIFY_SOURCE
Date: Tue, 26 May 2015 10:25:08 +0000
Message-ID: <7210.c105481908@nixpkgs.nixlore.dev>
In-Reply-To: <7210@nixpkgs.nixlore.dev>
References: <7210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7210#issuecomment-105481908
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an effort underway to modify gcc's default configuration so that these flags are used to compile (almost) all packages. Personally, I'd prefer not to merge those flags into all kinds of builds separately until then. I don't feel strongly about it, though.
