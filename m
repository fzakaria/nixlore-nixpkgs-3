From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: Remove deprecated flag from rndc-confgen
Date: Tue, 11 Jun 2019 07:14:26 +0000
Message-ID: <62972.c500717453@nixpkgs.nixlore.dev>
In-Reply-To: <62972@nixpkgs.nixlore.dev>
References: <62972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62972#issuecomment-500717453
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, this incompatibility wasn't mentioned in [the announcement](https://www.isc.org/blogs/bind-9-14-released/).  In any case, I see no use waiting with this, so it's in master: 24e974b9.  Thanks!  I confirmed the bind test is fixed by this.
