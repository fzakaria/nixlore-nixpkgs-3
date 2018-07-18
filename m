From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: manual: "python modules using pip in a virtualenv" example don't work
Date: Wed, 18 Jul 2018 16:13:01 +0000
Message-ID: <43737.c405988198@nixpkgs.nixlore.dev>
In-Reply-To: <43737@nixpkgs.nixlore.dev>
References: <43737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43737#issuecomment-405988198
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> think it was related to some pip update

Correct, pip 10 moved some private modules which certain tools were using.
