From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expose librhash
Date: Wed, 17 Jun 2015 09:51:07 +0000
Message-ID: <8366.c112741338@nixpkgs.nixlore.dev>
In-Reply-To: <8366@nixpkgs.nixlore.dev>
References: <8366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8366#issuecomment-112741338
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange, disabling install-static-lib also disabled the symlink from librhash.so -> librhash.so.0. Maybe we're better off deleting the static library after install rather than trying not to build it?
