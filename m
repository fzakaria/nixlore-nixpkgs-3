From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] BuildRustCrate: Fixing compilation issue on Darwin
Date: Tue, 28 Jan 2020 22:43:01 +0000
Message-ID: <74664.c579500998@nixpkgs.nixlore.dev>
In-Reply-To: <74664@nixpkgs.nixlore.dev>
References: <74664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74664#issuecomment-579500998
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe the rmeta are supposed to be barebones specifications of the library, which might potentially result in smaller closures.

I am tempted to give them a go. I currently have a rare issue where linking multiple `.rlib` files from different builders results in metadata hashsum mismatches. Maybe that fixes it.
