From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfs regressions on stable kernels
Date: Tue, 10 Feb 2015 12:55:26 +0000
Message-ID: <6231.c73694553@nixpkgs.nixlore.dev>
In-Reply-To: <6231@nixpkgs.nixlore.dev>
References: <6231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6231#issuecomment-73694553
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One line of the patch got malformed and should be `MODULE_AUTHOR("Clay Haapala <chaapala@cisco.com>");`, presumably because addresses get filtered in the e-mail to reduce spam.

I checked the patch fixes the xfs test problem, and pushed to master, 14.12, 14.04. Thanks!
