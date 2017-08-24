From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't send mail from php-fpm via sendmail
Date: Thu, 24 Aug 2017 14:06:17 +0000
Message-ID: <26611.c324645330@nixpkgs.nixlore.dev>
In-Reply-To: <26611@nixpkgs.nixlore.dev>
References: <26611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26611#issuecomment-324645330
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@florianjacob I'd have to resurrect my repro setup which I don't have time to do ATM. Sorry. IPv6 enabled and "Address family not supported" are suspicious. Try disabling IPv6 and see if the problem goes away, that will help narrow down what is going on.
