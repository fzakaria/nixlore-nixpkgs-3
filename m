From: "svend" <svend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnupg: 2.1.14 fails to install on Darwin (ld: symbol(s) not found for architecture x86_64)
Date: Tue, 09 Aug 2016 23:00:11 +0000
Message-ID: <17617.c238718327@nixpkgs.nixlore.dev>
In-Reply-To: <17617@nixpkgs.nixlore.dev>
References: <17617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17617#issuecomment-238718327
X-GitHub-Login: svend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Downgrading to gnupg 2.1.13 by reverting 00e8e4c2ed98ed915e54ee2ee8c402573588adee fixes the error for me.
