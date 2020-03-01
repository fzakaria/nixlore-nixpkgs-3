From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: Patch config.nix.in to reference host platform binaries
Date: Sun, 01 Mar 2020 06:18:29 +0000
Message-ID: <81317.r366837705@nixpkgs.nixlore.dev>
In-Reply-To: <81317@nixpkgs.nixlore.dev>
References: <81317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81317#pullrequestreview-366837705
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can you also split the patching of config.nix.in and the cleanup into two separate commits, so we can only backport the fix into 20.03?
