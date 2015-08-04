From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fc-match fails to match fonts set in fonts.defaultFonts
Date: Tue, 04 Aug 2015 08:02:23 +0000
Message-ID: <9110.c127512841@nixpkgs.nixlore.dev>
In-Reply-To: <9110@nixpkgs.nixlore.dev>
References: <9110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9110#issuecomment-127512841
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd try to find the cause with help of `$FC_DEBUG`; see [docs](http://www.freedesktop.org/software/fontconfig/fontconfig-user.html).
