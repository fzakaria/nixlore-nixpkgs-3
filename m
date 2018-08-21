From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] patchelf: 0.10-pre-20180108 -> 0.10-pre-20180509, minor touchup
Date: Tue, 21 Aug 2018 22:41:02 +0000
Message-ID: <45449.c414844592@nixpkgs.nixlore.dev>
In-Reply-To: <45449@nixpkgs.nixlore.dev>
References: <45449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45449#issuecomment-414844592
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `patchelfUnstable` never built on darwin, restrict to linux perhaps?

https://hydra.nixos.org/job/nixpkgs/trunk/patchelfUnstable.x86_64-darwin/all
