From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] unzip: CVE-2019-13232 (release-19.03)
Date: Thu, 25 Jul 2019 16:20:17 +0000
Message-ID: <64910.c515110255@nixpkgs.nixlore.dev>
In-Reply-To: <64910@nixpkgs.nixlore.dev>
References: <64910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64910#issuecomment-515110255
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see many lua's `*.rock` files fail due to this.  In our builds it shows as
> Error: Failed unpacking rock file: /build/compat53-0.7-1.src.rock: failed extracting /build/compat53-0.7-1.src.rock
