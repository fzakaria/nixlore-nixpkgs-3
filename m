From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recommend buildGoPackage instead of buildGoModule in the nixpkgs manual
Date: Mon, 13 Apr 2020 21:25:40 +0000
Message-ID: <84826.c613105928@nixpkgs.nixlore.dev>
In-Reply-To: <84826@nixpkgs.nixlore.dev>
References: <84826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84826#issuecomment-613105928
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Really? I always thought as a reviewer it was the other way around! Since `buildGoPackage` is documented as a function to build ["legacy"](https://nixos.org/nixpkgs/manual/#ssec-go-legacy) Go programs, not supporting Go modules. I thought Nixpkgs considers Go modules and `buildGoModule` as the future...
