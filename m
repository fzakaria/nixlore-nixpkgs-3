From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HiDPI support
Date: Sun, 17 Jul 2016 23:53:56 +0000
Message-ID: <12345.c233211617@nixpkgs.nixlore.dev>
In-Reply-To: <12345@nixpkgs.nixlore.dev>
References: <12345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12345#issuecomment-233211617
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Integer factors might be one way to at least improve this (console fonts are raster). That said, the quality might still suffer, and we might need custom tools to do this correctly and also fit into initrd. I haven't done any research into PSF (fonts' format) handling yet.
