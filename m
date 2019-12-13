From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rdbtools: init at 0.1.14
Date: Fri, 13 Dec 2019 22:59:11 +0000
Message-ID: <68631.c565640663@nixpkgs.nixlore.dev>
In-Reply-To: <68631@nixpkgs.nixlore.dev>
References: <68631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68631#issuecomment-565640663
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, but works both with both versions, so when we change the default version to `python3` it should work without any change. I was just thinking to leave it as is, so you do need `python3` on system if only using this package.

It would be the same thing with python2, the python closure in nixpkgs is ~110MB, and it get's "reused" by many other packages, so it's actual cost is quite amortized.
