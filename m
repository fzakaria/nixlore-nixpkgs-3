From: "myclevorname" <myclevorname@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: TiLP
Date: Tue, 26 Nov 2024 23:11:11 +0000
Message-ID: <76098.c2502152178@nixpkgs.nixlore.dev>
In-Reply-To: <76098@nixpkgs.nixlore.dev>
References: <76098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76098#issuecomment-2502152178
X-GitHub-Login: myclevorname
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libglade had been [removed](https://github.com/NixOS/nixpkgs/pull/155061) from Nixpkgs partially due to its dependency on Python 2. The libti* dependencies stayed because they are not affected by that change, despite tilp2 getting dropped. The workaround on my system uses the 21.11 channel, the last to contain it. If you wanted it re-added into Nixpkgs, you would have to rewrite a large portion of TILP to not use libglade.
