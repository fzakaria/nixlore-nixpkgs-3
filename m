From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-headers: Improve derivation, removing cross arg
Date: Thu, 24 Aug 2017 15:34:54 +0000
Message-ID: <28519.r58417647@nixpkgs.nixlore.dev>
In-Reply-To: <28519@nixpkgs.nixlore.dev>
References: <28519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28519#pullrequestreview-58417647
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With that note, I think I'll merge for the same reasons of unblocking everything else I want to do for 17.09.

@dezgeg We can move the `kernelArch` fallback code to https://github.com/NixOS/nixpkgs/blob/master/lib/systems/default.nix#L17 if you like.
