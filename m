From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Add Mastodon package and module
Date: Wed, 08 Apr 2020 10:00:15 +0000
Message-ID: <78810.c610867636@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810#issuecomment-610867636
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a daily systemd timer to prune old medias: https://github.com/nyanloutre/nixpkgs/commit/a8c4d12580506a3bad376c1ae77a45a2bc145386

By default it delete medias from remote server older than 7 days (maybe add an option to configure this ?)

Without it the media folder can grow pretty quickly.
