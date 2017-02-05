From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: languagetool: desn't work with language other than english.
Date: Sun, 05 Feb 2017 11:58:51 +0000
Message-ID: <21283.c277515164@nixpkgs.nixlore.dev>
In-Reply-To: <21283@nixpkgs.nixlore.dev>
References: <21283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21283#issuecomment-277515164
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I observed a probably related issue: i have installed several `hunspell` dictionaries, but only `en_US` (`hunspell-dict-en-us-wordlist-2014.11.17`) got recognised by applications such as *Evolution* email client, not even other English dictionaries (`en_GB-ise`, `en_GB-ize`).

Is this the same issue?  What could make `en_US` special?
