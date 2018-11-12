From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-airflow: init at 1.9.0
Date: Mon, 12 Nov 2018 03:10:47 +0000
Message-ID: <44028.c437739016@nixpkgs.nixlore.dev>
In-Reply-To: <44028@nixpkgs.nixlore.dev>
References: <44028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44028#issuecomment-437739016
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It built locally. Not sure what's usually done for `pypi2nix` packages, there seems to be only one other (`gdbgui`). The other one defines more fields for `meta` in its `default.nix`, though it looks like here everything is accounted for. Maybe @FRidh, @Mic92 or @garbas know more about adding `pypi2nix` packages in nix.
