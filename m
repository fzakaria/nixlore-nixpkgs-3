From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: how to mkDerivation with no srcs
Date: Fri, 17 Mar 2017 17:29:14 +0000
Message-ID: <23971.c287419782@nixpkgs.nixlore.dev>
In-Reply-To: <23971@nixpkgs.nixlore.dev>
References: <23971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23971#issuecomment-287419782
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anything related to a phase is void if you disable that phase or exchange its code &ndash; I'd think that doesn't need mentioning explicitly.
