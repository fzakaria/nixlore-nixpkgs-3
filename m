From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deluge 2.0.3 and libtorrentRasterbar 1.2.5
Date: Wed, 15 Jan 2020 14:50:07 +0000
Message-ID: <77762.c574693335@nixpkgs.nixlore.dev>
In-Reply-To: <77762@nixpkgs.nixlore.dev>
References: <77762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77762#issuecomment-574693335
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests are not working currently.
Icon issue is still there when deluge is run from nix-shell, I will have a look.
I hope we can make it so that users can just decide what deluge version to use by setting a package option. Not sure if it is necessary to run them in parallel.
