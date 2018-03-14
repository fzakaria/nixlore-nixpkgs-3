From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [RFC] nixpkgs/tests: create nixos-independent PoC tests
Date: Wed, 14 Mar 2018 17:31:36 +0000
Message-ID: <36842.c373108542@nixpkgs.nixlore.dev>
In-Reply-To: <36842@nixpkgs.nixlore.dev>
References: <36842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36842#issuecomment-373108542
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bit of craziness to illustrate non-locality: if I don't set a font for `xelatex`, the result works with `evince` but not `zathura`; at the same time, a similar minimal test with `pdflatex` produces a PDF that works fine for `zathura`. As I was creating a test, I declared this a problem with the test itself; if it were a regression — I am not sure if it can be reasonably assigned to either Zathura or TeXLive.
