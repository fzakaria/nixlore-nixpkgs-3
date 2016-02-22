From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Okular now extremely slow at rendering EPUB documents
Date: Mon, 22 Feb 2016 11:01:48 +0000
Message-ID: <9644.c187124859@nixpkgs.nixlore.dev>
In-Reply-To: <9644@nixpkgs.nixlore.dev>
References: <9644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9644#issuecomment-187124859
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyway, could you attach examples of such slow files ?

I can.
http://www.spacians.net/files/spacians.epub
22 seconds to open, scrolling is slow.
Tested at Fedora 22 (so, this bug is distributive-independent), core2duo(3166) + 4Gb RAM.
Nexus 7 with Android 6 opens this file in ~8 seconds (tested DocumentViewer and CoolReader).
