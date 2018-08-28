From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Deprecate platform aliases
Date: Tue, 28 Aug 2018 20:53:58 +0000
Message-ID: <45717.c416736851@nixpkgs.nixlore.dev>
In-Reply-To: <45717@nixpkgs.nixlore.dev>
References: <45717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45717#issuecomment-416736851
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Actually `isArm` was deprecated in 18.03, so it can be removed immediately.~~ https://github.com/NixOS/nixpkgs/blob/18.03/lib/systems/inspect.nix doesn't have it, only https://github.com/NixOS/nixpkgs/blob/release-18.03/lib/systems/inspect.nix . So we need remove no earlier than after 18.09 for that too.
