From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leancrypto: fix cross compilation
Date: Fri, 25 Dec 2026 07:50:30 +0000
Message-ID: <607043.c8060196721@nixpkgs.nixlore.dev>
In-Reply-To: <607043@nixpkgs.nixlore.dev>
References: <607043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607043#issuecomment-8060196721
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I verified that it fixes `pkgsCross.aarch64-multiplatform.leancrypto` build (from x86_64 NixOS).  I like the diff, too.
