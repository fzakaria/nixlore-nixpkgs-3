From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: no " in mailbox.name
Date: Fri, 09 Feb 2018 11:51:58 +0000
Message-ID: <34759.c364413719@nixpkgs.nixlore.dev>
In-Reply-To: <34759@nixpkgs.nixlore.dev>
References: <34759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34759#issuecomment-364413719
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well the other solution would be to use `stringToCharacters` and check for `"` using `elem`. But that's probably horribly inefficient.

I asked them about escaping on IRC.
