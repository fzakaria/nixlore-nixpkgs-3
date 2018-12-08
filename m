From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python SyntaxError when building python37Packages.robotframework-selenium2library
Date: Sat, 08 Dec 2018 14:02:35 +0000
Message-ID: <51727.c445461549@nixpkgs.nixlore.dev>
In-Reply-To: <51727@nixpkgs.nixlore.dev>
References: <51727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51727#issuecomment-445461549
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> that error indicates that robotframework-selenium2library is Python 2 only.

Ah, why is `nox-review` trying to build it for Python 3, then?
