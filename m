From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd: change location config file
Date: Sat, 29 Dec 2018 19:55:42 +0000
Message-ID: <41744.c450516073@nixpkgs.nixlore.dev>
In-Reply-To: <41744@nixpkgs.nixlore.dev>
References: <41744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41744#issuecomment-450516073
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change was also proposed for nginx, which I was against for reasons, see https://github.com/NixOS/nixpkgs/pull/52098#issuecomment-450193761

I guess it's not as prevalent with ssh though, so this is probably okay. But I'd still prefer it being linked directly and having a `configFile` option for viewing the file.
