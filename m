From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS installer (14.12): reconfiguration requires network due to (sic!) manual rebuild
Date: Thu, 24 Sep 2015 21:45:45 +0000
Message-ID: <10036.c143058966@nixpkgs.nixlore.dev>
In-Reply-To: <10036@nixpkgs.nixlore.dev>
References: <10036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10036#issuecomment-143058966
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW, why does --keep-going fail in the end if something fails to build? I'd rather make it switch no matter what.

There's nothing to switch to. BTW, that fix can only help with the manual.
