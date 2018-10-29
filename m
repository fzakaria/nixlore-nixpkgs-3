From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idris: 1.3.0 -> 1.3.1
Date: Mon, 29 Oct 2018 16:30:25 +0000
Message-ID: <49407.c433979690@nixpkgs.nixlore.dev>
In-Reply-To: <49407@nixpkgs.nixlore.dev>
References: <49407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49407#issuecomment-433979690
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We cannot accept changes to `hackage-packages.nix` because it is auto updated and the next time the auto-updater is run this will get updated.
