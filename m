From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fragments: init at 1.3
Date: Mon, 04 Mar 2019 00:56:25 +0000
Message-ID: <56793.c469085212@nixpkgs.nixlore.dev>
In-Reply-To: <56793@nixpkgs.nixlore.dev>
References: <56793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56793#issuecomment-469085212
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we package the transmission as a separate derivation?

I think so.
I'd have to sync it with whatever version the submodule is checked out at https://github.com/transmission/transmission/commit/4a4233feae0655d8a9a0e9810d74fadc722b4237 and add a patch to use it.
