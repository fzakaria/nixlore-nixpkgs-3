From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sage: wrong hash for cypari2 patch
Date: Thu, 14 Feb 2019 20:25:56 +0000
Message-ID: <55780.c463781138@nixpkgs.nixlore.dev>
In-Reply-To: <55780@nixpkgs.nixlore.dev>
References: <55780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55780#issuecomment-463781138
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I think the truncation is because they [use](https://groups.google.com/forum/#!topic/sage-devel/SoIBiKbeLFM) an outdated cgit and `filterdiff` is broken. The other difference is because of the changed `exclude`. Should be fixed in #55783. Thanks for the report.
