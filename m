From: "vitiral" <vitiral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to use buildRustCrate?
Date: Thu, 08 Mar 2018 15:57:21 +0000
Message-ID: <32720.c371530847@nixpkgs.nixlore.dev>
In-Reply-To: <32720@nixpkgs.nixlore.dev>
References: <32720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32720#issuecomment-371530847
X-GitHub-Login: vitiral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer just want to make sure, you're not using ramfs anywhere are you? I'm not sure where nix-rust stores temporary artifacts, but if it's /tmp and /tmp uses ramfs that could easily exhaust your memory.
