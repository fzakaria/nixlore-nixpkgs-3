From: "xbubli" <xbubli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable KDE integration in LibreOffice
Date: Sat, 16 Nov 2019 09:42:02 +0000
Message-ID: <73387.c554621579@nixpkgs.nixlore.dev>
In-Reply-To: <73387@nixpkgs.nixlore.dev>
References: <73387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73387#issuecomment-554621579
X-GitHub-Login: xbubli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IDK what versions of Libreoffice you people package, but kde4 has been deprecated from Libreoffice 6.3 on. In Libreoffice 6.2 both kde4 and kde5 can be built, but are mutually exclusive at runtime so you can't have both. 
But kde5 in 6.2 is in pretty good shape and we keep backporting critical bugfixes (although we haven't had one in months :-)) For example we backported all of the threading bugfixes, so should you people deploy any extensions, they no longer deadlock
