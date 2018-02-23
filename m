From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS system misconfiguration: ldconfig -p has exit status 1
Date: Fri, 23 Feb 2018 12:54:03 +0000
Message-ID: <35387.c368001513@nixpkgs.nixlore.dev>
In-Reply-To: <35387@nixpkgs.nixlore.dev>
References: <35387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35387#issuecomment-368001513
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a difference between "empty cache" and "no cache" though and we have the second case -- I don't think changing behaviour of `ldconfig` is a good idea. We could add an empty cache but is there any merit to it?
