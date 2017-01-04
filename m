From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: create a fetchpypi function thats using blake2b for the crypto hash (python)
Date: Wed, 04 Jan 2017 12:07:27 +0000
Message-ID: <21637.c270356832@nixpkgs.nixlore.dev>
In-Reply-To: <21637@nixpkgs.nixlore.dev>
References: <21637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21637#issuecomment-270356832
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately those hashes are checked by nix itself, and we'd need to add blake2b to nix.
