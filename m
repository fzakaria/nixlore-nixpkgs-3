From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustpackage: failed to load source for a dependency on $x
Date: Sun, 19 Aug 2018 09:21:26 +0000
Message-ID: <44465.c414114900@nixpkgs.nixlore.dev>
In-Reply-To: <44465@nixpkgs.nixlore.dev>
References: <44465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44465#issuecomment-414114900
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as suggested by @jD91mZM2 we can also require people to add `cargoSha256Version = 2;` to their buildRustPackage expressions to get the new behavior, and fallback on the old behavior otherwise.
