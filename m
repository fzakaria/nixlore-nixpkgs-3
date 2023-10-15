From: "RaunakChhatwal" <RaunakChhatwal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC has unwanted flags
Date: Sun, 15 Oct 2023 23:48:17 +0000
Message-ID: <18995.c1763540796@nixpkgs.nixlore.dev>
In-Reply-To: <18995@nixpkgs.nixlore.dev>
References: <18995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18995#issuecomment-1763540796
X-GitHub-Login: RaunakChhatwal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exactly, and it seems to me that the least disruptive way to do this would be to set the default hardeningDisable to [ "all" ] and all nix packages explicitly set hardeningDisable = [ ];
