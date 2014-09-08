From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git has an undeclared runtime dependency on ssh
Date: Mon, 08 Sep 2014 19:22:27 +0000
Message-ID: <1923.c54873004@nixpkgs.nixlore.dev>
In-Reply-To: <1923@nixpkgs.nixlore.dev>
References: <1923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1923#issuecomment-54873004
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've decided to add a wrapper, since maintaining patches for `ssh` references is going to be a burden. We still need to be able to specify public keys for ssh  to pick them up.
