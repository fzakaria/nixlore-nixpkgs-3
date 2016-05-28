From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perlPackages.X11XCB no longer builds. Holds back nixos-unstable.
Date: Sat, 28 May 2016 15:38:25 +0000
Message-ID: <15771.c222314620@nixpkgs.nixlore.dev>
In-Reply-To: <15771@nixpkgs.nixlore.dev>
References: <15771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15771#issuecomment-222314620
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had tried to fix it by upgrading. The perl package apparently uses non-public functions. I had filed a bug on CPAN, though I don't know if that was a good place: https://rt.cpan.org/Public/Bug/Display.html?id=114732 In nixpkgs the only dependant is i3. We might resurrect old libxcb and keep a copy, I suppose.
