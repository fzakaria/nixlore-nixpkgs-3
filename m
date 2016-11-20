From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boinc service: init
Date: Sun, 20 Nov 2016 22:55:03 +0000
Message-ID: <20429.c261812739@nixpkgs.nixlore.dev>
In-Reply-To: <20429@nixpkgs.nixlore.dev>
References: <20429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20429#issuecomment-261812739
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure is due to https://github.com/NixOS/nixpkgs/commit/f7c097556ba96375bf69b13ed3b0613e59722011, surely unrelated to this PR.

For test examples, see https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/dnscrypt-proxy.nix for a trivial test and https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/bittorrent.nix for a more complex example. Anyway, this can be added later.
