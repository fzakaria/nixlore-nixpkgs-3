From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdm: 1.8 -> 1.9.0.20170124
Date: Sat, 04 Nov 2017 12:10:37 +0000
Message-ID: <31238.c341892066@nixpkgs.nixlore.dev>
In-Reply-To: <31238@nixpkgs.nixlore.dev>
References: <31238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31238#issuecomment-341892066
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. Actually, since it looks like we want the freshest and not the releases, `updateWalker=true;` should be removed, because it is supposed to update to releases.
