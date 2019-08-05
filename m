From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitkraken: 6.0.0 -> 6.0.1
Date: Mon, 05 Aug 2019 11:53:30 +0000
Message-ID: <65924.c518203422@nixpkgs.nixlore.dev>
In-Reply-To: <65924@nixpkgs.nixlore.dev>
References: <65924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65924#issuecomment-518203422
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To start, it looks like certain binaries need `openssl_1_1` and `e2fsprogs`.
From there I think something is up with the native modules.
