From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: Enable make check
Date: Tue, 18 Feb 2014 17:37:39 +0000
Message-ID: <1753.c35410833@nixpkgs.nixlore.dev>
In-Reply-To: <1753@nixpkgs.nixlore.dev>
References: <1753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1753#issuecomment-35410833
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO enabling tests doesn't enhance the glib package output in any way, so I would use version without tests in other packages. But still, we should keep the tested version there (the one can depend on those glib-depending tools), and we should e.g. make channel bumps depend on those glib tests (incl. mails to maintainers, etc.).

This way I suggest, the expression is also much easier to write (or read/understand).
