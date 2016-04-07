From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goPackages: make it easier to automate updates
Date: Thu, 07 Apr 2016 19:21:42 +0000
Message-ID: <13819.c207056394@nixpkgs.nixlore.dev>
In-Reply-To: <13819@nixpkgs.nixlore.dev>
References: <13819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13819#issuecomment-207056394
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to generate complete separate derivations for few big packages with `go2nix`. I encountered one error with Consul that needs one more change in `buildGoPackage` https://github.com/NixOS/nixpkgs/pull/14493. I can try to extract common dependencies for all generated packages with `go2nix` then.
