From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: 10.3.18 -> 10.3.20
Date: Tue, 12 Nov 2019 19:27:18 +0000
Message-ID: <73267.c553075735@nixpkgs.nixlore.dev>
In-Reply-To: <73267@nixpkgs.nixlore.dev>
References: <73267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73267#issuecomment-553075735
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've dug into this on darwin and I can confirm that the patch is already present in this version of mariadb and can simply be removed.

Similarly the patch appears to be present in version 3.1.5 of mariadb-connector-c, which this PR doesn't update but whoever does update that should be aware.
