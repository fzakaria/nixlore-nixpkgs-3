From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fc-match fails to match fonts set in fonts.defaultFonts
Date: Tue, 04 Aug 2015 12:33:36 +0000
Message-ID: <9110.c127586082@nixpkgs.nixlore.dev>
In-Reply-To: <9110@nixpkgs.nixlore.dev>
References: <9110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9110#issuecomment-127586082
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IPAPGothic is in your detailed list. Anyway, I don't know the exact semantics of fontconfig and I don't see it directly in the docs. I would think this font gets pruned (see [the `-a` parameter](http://linux.die.net/man/1/fc-match)) because whatever additional font requirements you specify, DejaVu will be in front and shadowing it.
