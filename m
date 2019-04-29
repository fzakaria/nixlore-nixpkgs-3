From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] p11-kit: 0.23.14 -> 0.23.15
Date: Mon, 29 Apr 2019 19:31:42 +0000
Message-ID: <54750.c487712792@nixpkgs.nixlore.dev>
In-Reply-To: <54750@nixpkgs.nixlore.dev>
References: <54750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54750#issuecomment-487712792
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran a local nix-review and could build all direct reverse-deps :
```shell
deepin.deepin-terminal empathy epiphany evolution-data-server flatpak
gcr glib-networking gnome3.evolution gnome3.gnome-keyring
gnome3.seahorse gnutls kodi libgdata tlspool webkit
```

But let's wait for the current staging pile to clear before merging.
