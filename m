From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyln-client: init at 0.8.0
Date: Tue, 05 May 2020 09:20:49 +0000
Message-ID: <86882.c623948373@nixpkgs.nixlore.dev>
In-Reply-To: <86882@nixpkgs.nixlore.dev>
References: <86882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86882#issuecomment-623948373
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This obsoletes #68311, since `pylightning` is now kinda deprecated (they don’t state this anywhere explicitly, but what is happening is they are breaking their Python bindings into better organised modules, and at this time `pylightning` is just a compatibility shim around `pyln-client`). Plugins are being switched to `pyln-client` instead of `pylightning` too.
