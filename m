From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] salt: Prefer to load Nix libcrypto
Date: Wed, 17 Jan 2018 22:08:39 +0000
Message-ID: <33971.c358464819@nixpkgs.nixlore.dev>
In-Reply-To: <33971@nixpkgs.nixlore.dev>
References: <33971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33971#issuecomment-358464819
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm talking about setup when Nix Salt master makes commands via `salt-ssh` to NixOS minion host. Without https://github.com/NixOS/nixpkgs/pull/33972 it would be pain to do this (but probably better tool here is NixOps).

But I'm all for this patch, it is simpler than my previous one.
