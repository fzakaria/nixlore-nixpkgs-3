From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] DNS resolver security updates for "nxnsattack"
Date: Mon, 01 Jun 2020 14:29:10 +0000
Message-ID: <88159.c636892655@nixpkgs.nixlore.dev>
In-Reply-To: <88159@nixpkgs.nixlore.dev>
References: <88159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88159#issuecomment-636892655
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, upgrading BIND from 9.14 to 9.16 would probably be desirable soon.  (But _I_ won't be looking into that.)
> BIND 9.16 has replaced 9.14 as the current stable version. This BIND release is the last one in the BIND 9.14 release train. For those needing long-term support, the current Extended Support Version (ESV) is BIND 9.11, which will be supported until at least December 2021. See https://kb.isc.org/docs/aa-00896 for details of ISC's software support policy.
