From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fontforge needs libpng at runtime
Date: Sun, 11 Jan 2015 22:38:00 +0000
Message-ID: <5716.c69515404@nixpkgs.nixlore.dev>
In-Reply-To: <5716@nixpkgs.nixlore.dev>
References: <5716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5716#issuecomment-69515404
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch build the package fine, but the issues is still exactly the same.
Did the sample cmdline work for you?

$  fontimage -o test.png DejaVuSans.ttf
Copyright (c) 2000-2011 by George Williams.
 Executable based on sources from 13:48 GMT 22-Feb-2011-TtfDb-NoPython.
 Library based on sources from 13:48 GMT 22-Feb-2011.
This font contains both a 'kern' table and a 'GPOS' table.
  The 'kern' table will only be read if there is no 'kern' feature in 'GPOS'.
Use-my-metrics flag set on at least two components in glyph 685
The glyph named mu is mapped to U+00B5.
  But its name indicates it should be mapped to U+03BC.
The glyph named Delta is mapped to U+2206.
  But its name indicates it should be mapped to U+0394.
libpng.so.2: cannot open shared object file: No such file or directoryCould not write out.png
