From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3 improvements
Date: Fri, 14 Nov 2014 10:44:11 +0000
Message-ID: <247.c63041216@nixpkgs.nixlore.dev>
In-Reply-To: <247@nixpkgs.nixlore.dev>
References: <247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247#issuecomment-63041216
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat probably yes, but that would build twice the stuff including webkit. So maybe it's better to package gnome 3.14, test it and make it the default :)
The problem about gtk is that css is not subject to any kind of ABI/API compatibility. Developers cheat :P
