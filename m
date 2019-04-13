From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installation on Docker image (derived from ubuntu:18.04) does not set NIX_PATH
Date: Sat, 13 Apr 2019 17:39:01 +0000
Message-ID: <59370.c482848640@nixpkgs.nixlore.dev>
In-Reply-To: <59370@nixpkgs.nixlore.dev>
References: <59370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59370#issuecomment-482848640
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But you would need to do `. nix-profile` anyway. But it would say so to you.
Because I just improved the quality of the installer more and more until it become a rewrite. I not added very much functionality there beyond improving mush of it's robustness, for the purpose to be drop-in mergeable.
