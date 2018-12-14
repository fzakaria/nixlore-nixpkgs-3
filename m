From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.webkitgtk: 2.22.4 -> 2.22.5
Date: Fri, 14 Dec 2018 18:07:00 +0000
Message-ID: <51991.c447405807@nixpkgs.nixlore.dev>
In-Reply-To: <51991@nixpkgs.nixlore.dev>
References: <51991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51991#issuecomment-447405807
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog https://webkitgtk.org/2018/12/13/webkitgtk2.22.5-released.html

Fixes a security issue https://webkitgtk.org/security/WSA-2018-0009.html:

> Versions affected: WebKitGTK+ before 2.22.5 and WPE WebKit before 2.22.3.
    Credit to HyungSeok Han, DongHyeon Oh, and Sang Kil Cha of KAIST Softsec Lab, Korea.
    Processing maliciously crafted web content may lead to arbitrary code execution. Multiple memory corruption issues were addressed with improved memory handling.

This should probably go to master.
