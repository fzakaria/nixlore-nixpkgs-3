From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adopt "clear linux" patches?
Date: Wed, 03 Jul 2019 18:30:10 +0000
Message-ID: <63708.c508207384@nixpkgs.nixlore.dev>
In-Reply-To: <63708@nixpkgs.nixlore.dev>
References: <63708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63708#issuecomment-508207384
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some packages work OOTB with aggressive optimizations, others need workarounds (see GentooLTO's work here: https://github.com/InBetweenNames/gentooLTO/blob/master/sys-config/ltoize/files/package.cflags/ltoworkarounds.conf). All in all, I'd love to see NixOS support more aggressive optimizations (with workarounds added as-needed) for those who are willing to take the time and risk of using them. Obviously it would have to be an exclusively opt-in feature since it would most likely violate purity and could break after any given update.

Those workarounds are pretty extensive though! I think we can accomplish those with overlays, although it's a little scary how much can break from LTO. Maybe an external project could try those out.
