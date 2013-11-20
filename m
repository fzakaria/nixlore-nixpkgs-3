From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] grsecurity improvements
Date: Wed, 20 Nov 2013 22:20:30 +0000
Message-ID: <1187.c28937429@nixpkgs.nixlore.dev>
In-Reply-To: <1187@nixpkgs.nixlore.dev>
References: <1187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1187#issuecomment-28937429
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that the PaX marking phases should be run always (regardless of the option). It's supposed just to set some flags in ELF and have no effect if you don't run a supporting kernel. Now most of X-depending stuff has a changed hash if you specify the option (e.g. through polkit).
