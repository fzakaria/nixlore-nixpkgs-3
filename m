From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_5_0 not working even through it appears with nix search
Date: Sun, 30 Jun 2019 22:28:15 +0000
Message-ID: <63951.c507072553@nixpkgs.nixlore.dev>
In-Reply-To: <63951@nixpkgs.nixlore.dev>
References: <63951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63951#issuecomment-507072553
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

5.0 line of kernels was EOL-ed upstream and removed on nixpkgs master/unstable.  It got removed on 19.03 as well (#63484), though that's so recent that the channel hasn't caught up on that (probably, that'd be why it's still shown in the list).

BTW, the web page shows packages/manuals/... for the current stable branch (19.03).
