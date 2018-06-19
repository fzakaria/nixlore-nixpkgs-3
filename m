From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin reproducible builds
Date: Tue, 19 Jun 2018 03:52:00 +0000
Message-ID: <21629.c398266212@nixpkgs.nixlore.dev>
In-Reply-To: <21629@nixpkgs.nixlore.dev>
References: <21629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21629#issuecomment-398266212
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably obvious, but I'm pretty sure we could fight the `LC_UUID` randomness quite easily. There's a `-no_uuid` flag to `ld` that would do it, but I don't know if other tooling would dislike binaries produced that way.
