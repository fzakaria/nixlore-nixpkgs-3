From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't upgrade from 17.03
Date: Wed, 29 Aug 2018 07:58:03 +0000
Message-ID: <45685.c416861461@nixpkgs.nixlore.dev>
In-Reply-To: <45685@nixpkgs.nixlore.dev>
References: <45685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45685#issuecomment-416861461
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For people of the future: The problem is that the version of nix in 17.03 (1.11.14) is unable to parse the nixpkgs of 18.03 due to subtle changes to the language.

1.11.14 can however parse the nixpkgs of 17.09 which has nix 1.11.16, which in turn is also able to parse nixpkgs in 18.03
