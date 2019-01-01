From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enforce no ":" in "hashedPassword" (perhaps a check)
Date: Tue, 01 Jan 2019 19:14:23 +0000
Message-ID: <12008.c450750948@nixpkgs.nixlore.dev>
In-Reply-To: <12008@nixpkgs.nixlore.dev>
References: <12008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12008#issuecomment-450750948
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/commit/4363ce16cf070239310c56c888311ea14e4f4ecd "works" in the sense the build fails when an hash is invalid but produce no meaningful error.
Also it scatters the hashes in the nix store so it should be changed shomehow but I don't know any other way.
