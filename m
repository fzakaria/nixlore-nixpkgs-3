From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Wed, 14 Nov 2018 13:59:12 +0000
Message-ID: <45950.c438670872@nixpkgs.nixlore.dev>
In-Reply-To: <45950@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-438670872
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installing polari to systemPackages instead of with nix-env solved the problem for some reason.

Edit: this was the error I got with nix-env installation:
> nov. 14 14:49:21 x1 .mission-contro[2166]: request_connection_cb: RequestConnection failed: The name org.freedesktop.Telepathy.ConnectionManager.idle was not provided by any .service files
