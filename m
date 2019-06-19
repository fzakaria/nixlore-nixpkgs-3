From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapTools.makeSnap: init
Date: Wed, 19 Jun 2019 06:04:35 +0000
Message-ID: <63457.c503419569@nixpkgs.nixlore.dev>
In-Reply-To: <63457@nixpkgs.nixlore.dev>
References: <63457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63457#issuecomment-503419569
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is actually blocked on upstream support (cc @jdstrand). Snap's store validates every path in the package exists, and thinks `/nix/store/foo` does not exist when it does.
