From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] FreeBSD support
Date: Sun, 03 Jan 2016 10:41:34 +0000
Message-ID: <10816.c168486249@nixpkgs.nixlore.dev>
In-Reply-To: <10816@nixpkgs.nixlore.dev>
References: <10816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10816#issuecomment-168486249
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While testing this, `cyrus_sasl` wouldn't build on x86_64-linux; for now I've made the fetched patch and `autoreconfHook` conditional.
