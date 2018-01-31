From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: poor quality of aria2 package
Date: Wed, 31 Jan 2018 00:53:55 +0000
Message-ID: <34241.c361786441@nixpkgs.nixlore.dev>
In-Reply-To: <34241@nixpkgs.nixlore.dev>
References: <34241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34241#issuecomment-361786441
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ports are only opened if configure to do so, so this isn't a security issue.

Having it listen only locally isn't really a problem per se, but I agree it would be much neater with a mechanism to configure what it should be listening on.

Do you feel like taking a stab at a PR?
