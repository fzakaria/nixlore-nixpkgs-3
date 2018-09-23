From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlangR18: apply upstream patches to fix nondeterministic build failures
Date: Sun, 23 Sep 2018 08:12:39 +0000
Message-ID: <47202.c423799649@nixpkgs.nixlore.dev>
In-Reply-To: <47202@nixpkgs.nixlore.dev>
References: <47202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47202#issuecomment-423799649
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use `nix-prefetch-url` at all but run the build with dummy hashes first and copy the correct hash from the error message.
