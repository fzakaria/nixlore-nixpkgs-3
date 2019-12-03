From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitty: fix loading of library
Date: Tue, 03 Dec 2019 12:24:40 +0000
Message-ID: <74874.r326099899@nixpkgs.nixlore.dev>
In-Reply-To: <74874@nixpkgs.nixlore.dev>
References: <74874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74874#pullrequestreview-326099899
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works on NixOS unstable (tested with `nix-review`).
`printf \\a` in `kitty` makes a sound, no warning about `libcanberra`.

Still, Darwin build should be checked too.

Reviewed-by: Br1ght0ne <Br1ght0ne@users.noreply.github.com>
