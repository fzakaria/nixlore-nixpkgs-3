From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fc-match fails to match fonts set in fonts.defaultFonts
Date: Tue, 04 Aug 2015 11:06:17 +0000
Message-ID: <9110.c127566769@nixpkgs.nixlore.dev>
In-Reply-To: <9110@nixpkgs.nixlore.dev>
References: <9110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9110#issuecomment-127566769
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first `fc-match` result certainly seems consistent to me: you have DejaVu fonts as the first in `defaultFonts`, and that's what `fc-match` returns. Even `fc-match :lang=ja` will likely do so, as the fonts claim ja support.
