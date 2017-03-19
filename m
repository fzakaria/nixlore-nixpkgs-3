From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: no package for powerDNS
Date: Sun, 19 Mar 2017 14:47:34 +0000
Message-ID: <18703.c287621520@nixpkgs.nixlore.dev>
In-Reply-To: <18703@nixpkgs.nixlore.dev>
References: <18703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18703#issuecomment-287621520
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The venerable `bind` still can do both in one service; I haven't heard of direct support anywhere else, but I haven't really looked.  It's said nowadays almost noone does the combination.  (E.g. my employer operates both public recursor and authoritative DNS, but on disjoint IP sets.)

For testing it seems easiest to have them on a separate IP or port and let the client choose explicitly (if that fits your test case).
