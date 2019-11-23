From: "thedavidmeister" <thedavidmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: monero cannot connect to ledger s
Date: Sat, 23 Nov 2019 12:41:46 +0000
Message-ID: <73867.c557794761@nixpkgs.nixlore.dev>
In-Reply-To: <73867@nixpkgs.nixlore.dev>
References: <73867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73867#issuecomment-557794761
X-GitHub-Login: thedavidmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer i tested on a few other platforms including windows and mac and it seems the issue is with the version `15` of the cli for monero itself, i rolled back to `472e165b563f87c99275385b1a6979b7f3c01668` with version 14 of monero and it worked for me once more
