From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libsForQt5.qgpgme fails tests (breaking kde/plasma)
Date: Wed, 09 Jan 2019 08:13:59 +0000
Message-ID: <53632.c452608332@nixpkgs.nixlore.dev>
In-Reply-To: <53632@nixpkgs.nixlore.dev>
References: <53632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53632#issuecomment-452608332
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the keys used in this test expired on 2019-01-06, which explains why we suddenly saw this without any apparent reason. https://dev.gnupg.org/T3815#121469 :
> Oh,.. it is even worse. The conflict keys expired 2019-01-06 so they are actually expired right now.
>
> I'll change the test to use keys without expiry.
