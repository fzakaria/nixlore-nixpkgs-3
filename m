From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fontconfig warning when starting konsole
Date: Mon, 03 Apr 2017 16:21:48 +0000
Message-ID: <24596.c291194710@nixpkgs.nixlore.dev>
In-Reply-To: <24596@nixpkgs.nixlore.dev>
References: <24596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24596#issuecomment-291194710
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I think it's actually supposed to use `/etc/fonts/2.11/fonts.conf` which does not contain that section.  This error line actually doesn't happen for me on (older) 17.03.
