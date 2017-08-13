From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration: use Net::DBus to retrieve the list of units
Date: Sun, 13 Aug 2017 01:26:45 +0000
Message-ID: <28206.c322015855@nixpkgs.nixlore.dev>
In-Reply-To: <28206@nixpkgs.nixlore.dev>
References: <28206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28206#issuecomment-322015855
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth The library won't be absent - it's part of the Nix store, and included by its store path, just like `File::Slurp` is.
