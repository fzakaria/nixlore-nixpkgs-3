From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fix CoreCLR
Date: Thu, 05 Oct 2017 20:36:54 +0000
Message-ID: <25498.c334584720@nixpkgs.nixlore.dev>
In-Reply-To: <25498@nixpkgs.nixlore.dev>
References: <25498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25498#issuecomment-334584720
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to add these things to build this way back when. Maybe they are now causing the issue?

https://github.com/NixOS/nixpkgs/blob/1dd16a93741c425880ac81d1e611af7be050c96b/pkgs/development/compilers/coreclr/default.nix#L50-L63
