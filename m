From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyopenssl: 16.0.0 -> 16.1.0
Date: Thu, 29 Sep 2016 07:04:22 +0000
Message-ID: <18836.r2081628@nixpkgs.nixlore.dev>
In-Reply-To: <18836@nixpkgs.nixlore.dev>
References: <18836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18836#pullrequestreview-2081628
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

With Python 3.5 it fails running tests. It tries to build an extension but cannot find openssl/crypto.h
