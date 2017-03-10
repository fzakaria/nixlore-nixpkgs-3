From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libreoffice fails to build
Date: Fri, 10 Mar 2017 17:37:38 +0000
Message-ID: <23662.c285733922@nixpkgs.nixlore.dev>
In-Reply-To: <23662@nixpkgs.nixlore.dev>
References: <23662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23662#issuecomment-285733922
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LibreOffice 5.2.5.1 and 5.2.6.2 seems to use function setBreakType that was public in ICU 57.1 and is private in ICU 58.1 and ICU 58.2.

That's strange.  `APIChangeReport.html` included in icu (58.2) tarball doesn't mention that function at all.  It actually doesn't mention removing anything in 57 -> 58, only deprecating some APIs, etc.
