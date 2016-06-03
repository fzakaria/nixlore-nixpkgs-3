From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ati-unfree: Cannot build with kernel 4.{2, 3}
Date: Fri, 03 Jun 2016 09:02:13 +0000
Message-ID: <9903.c223527995@nixpkgs.nixlore.dev>
In-Reply-To: <9903@nixpkgs.nixlore.dev>
References: <9903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9903#issuecomment-223527995
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, segfault in `atiddxCheckXserverVersion`. Unfortunately that function is (only) in the binary blob so we can't even check the code. @jerith666: could it be that you [use GDM](http://oliverchang.github.io/2014/12/22/fixing-linux-amd-catalyst-linux-drivers-gdm/)?
