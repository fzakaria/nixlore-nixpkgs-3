From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs: 0.4.21 -> 0.4.22, use Go 1.12
Date: Mon, 09 Sep 2019 11:59:06 +0000
Message-ID: <68159.c529438264@nixpkgs.nixlore.dev>
In-Reply-To: <68159@nixpkgs.nixlore.dev>
References: <68159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68159#issuecomment-529438264
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl https://github.com/NixOS/nixpkgs/pull/68159/files#diff-036410e9211b4336186fc613f7200b12R4005-R4007

FTR, current `master` of `ipfs` successfully builds on 1.13.
I initially wanted to just apply (their) patch, but in the fix they also made a general dependency update, and IMO that's getting out of scope for our purpose.
I can also just create my own patch to fix the version such that we can use go 1.13 - please tell me which one you prefer.
