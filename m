From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update gnutls to fix CVE-2014-0092
Date: Wed, 05 Mar 2014 13:09:07 +0000
Message-ID: <1882.c36740088@nixpkgs.nixlore.dev>
In-Reply-To: <1882@nixpkgs.nixlore.dev>
References: <1882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1882#issuecomment-36740088
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change for 3.1 and 3.2 was done before in 738a5321bcd.

`gnutls2` is marked as broken there, which seems fine for me. These two packages can work with gnutls 3.2 [arch], so it will be better to update/fix those instead. Do you know any other reason to revive `gnutls2`?

[arch] https://www.archlinux.org/packages/community/x86_64/filezilla/ https://www.archlinux.org/packages/extra/x86_64/bitlbee/
