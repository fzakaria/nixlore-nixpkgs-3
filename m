From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xorg programs missing from "command-not-found"
Date: Sun, 28 Aug 2016 14:23:36 +0000
Message-ID: <11996.c242977598@nixpkgs.nixlore.dev>
In-Reply-To: <11996@nixpkgs.nixlore.dev>
References: <11996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11996#issuecomment-242977598
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is probably because of https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/release.nix#L283 drops all other `xorg.*` jobs than those specified there. I think that could just be dropped.
