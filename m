From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spaceFM-0.9.4 fails to lauch due to /bin/sh != bash
Date: Thu, 04 Sep 2014 18:17:48 +0000
Message-ID: <3916.c54521274@nixpkgs.nixlore.dev>
In-Reply-To: <3916@nixpkgs.nixlore.dev>
References: <3916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3916#issuecomment-54521274
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me it prints the error even if `/bin/sh` is a link to bash. The problem was introduced by the last update c53ae9b462 and disappears if reverted. CC: @Phreedom.
