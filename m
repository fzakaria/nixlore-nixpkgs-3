From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl_1_1_0: Fix CVE-2017-3738
Date: Sat, 06 Jan 2018 22:55:33 +0000
Message-ID: <33544.c355784281@nixpkgs.nixlore.dev>
In-Reply-To: <33544@nixpkgs.nixlore.dev>
References: <33544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33544#issuecomment-355784281
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of adding yet another file to `nixpkgs` wouldn't it be better to fetch the patch from `https://github.com/openssl/openssl/commit/5630661aecbea5fe3c4740f5fea744a1f07a6253.patch` ?
