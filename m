From: "phryneas" <phryneas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Oni (react based IDE)
Date: Sun, 07 Oct 2018 20:22:15 +0000
Message-ID: <38231.c427683900@nixpkgs.nixlore.dev>
In-Reply-To: <38231@nixpkgs.nixlore.dev>
References: <38231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38231#issuecomment-427683900
X-GitHub-Login: phryneas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto My patch is already a PR at https://github.com/moretea/yarn2nix/pull/75 - but I'm not 100% sure if it is the way to go. It breaks the previous file format of `yarn.nix`. Looking at nixpkgs, it's not that much of a problem because there seems to be only one yarn.nix (besides yarn2nix itself) in the hadoop derivation - but it might break people's private yarn.nix files.
Also, I don't know when a new version of yarn2nix will be released to nixpkgs - the last release seems to be from march and yarn2nix has undegone many changes since then, but there has not been a real release since.
