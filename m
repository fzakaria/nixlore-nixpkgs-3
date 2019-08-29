From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.uvloop: build failure
Date: Thu, 29 Aug 2019 22:38:08 +0000
Message-ID: <67492.c526387837@nixpkgs.nixlore.dev>
In-Reply-To: <67492@nixpkgs.nixlore.dev>
References: <67492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67492#issuecomment-526387837
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like it broke after https://github.com/NixOS/nixpkgs/pull/22357 got merged and seems to have been addressed upstream in 0.13.0, see: https://github.com/MagicStack/uvloop/issues/248
