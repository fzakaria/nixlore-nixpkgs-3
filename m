From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to use buildRustCrate?
Date: Thu, 08 Mar 2018 19:59:05 +0000
Message-ID: <32720.c371605829@nixpkgs.nixlore.dev>
In-Reply-To: <32720@nixpkgs.nixlore.dev>
References: <32720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32720#issuecomment-371605829
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vitiral I have `boot.tmpOnTmpfs = true` in my `configuration.nix` - so that could be the issue, yes.
