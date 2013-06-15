From: "craff" <craff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kerberos in openssh
Date: Sat, 15 Jun 2013 11:21:23 +0000
Message-ID: <627.c19495064@nixpkgs.nixlore.dev>
In-Reply-To: <627@nixpkgs.nixlore.dev>
References: <627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/627#issuecomment-19495064
X-GitHub-Login: craff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

Can you explain me what I should have done ?

Without the mkOpenssh, I could never make work a
   nix-env -iA openssh --arg withKerberos true
At least here
   nix-env -iA mkOpenssh --arg withKerberos true
works.

I think it is nice to have a few options visible by nix-env -qa * 
(like seeing with, without kerberos), but we can not make all options
available like this and I thought "--arg ..." was a good way to go,
but I am probably missing something.

By the way I did not see where to override thinks like this in a system
wide fashion ?

Thanks,
Christophe
