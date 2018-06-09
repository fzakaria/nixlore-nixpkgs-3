From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix: use curl with blocking resolver
Date: Sat, 09 Jun 2018 02:10:58 +0000
Message-ID: <41619.c395932353@nixpkgs.nixlore.dev>
In-Reply-To: <41619@nixpkgs.nixlore.dev>
References: <41619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41619#issuecomment-395932353
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW here's a branch that patches Nix to reduce sleep time when items are queued to the recommended duration: https://github.com/dtzWill/nixpkgs/tree/fix/nix-curl-760

(which fixes the badness I was experiencing re:7.60 vs 7.59)

I'll make a PR on the nix repo to discuss the change/idea.
