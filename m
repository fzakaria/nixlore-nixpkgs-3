From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Backport python 3.6.8 and 3.7.2 to 18.09
Date: Wed, 26 Dec 2018 18:25:29 +0000
Message-ID: <52821.c450005039@nixpkgs.nixlore.dev>
In-Reply-To: <52821@nixpkgs.nixlore.dev>
References: <52821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52821#issuecomment-450005039
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's https://bugs.python.org/file45178/issue24658-3-3.6.diff that fails to apply and that was added for https://bugs.python.org/issue24658. Looking at the issue there are now patches for this in 3.6 so I think we can remove it.

It's annoying not being able to test, so cc @LnL7 @copumpkin
