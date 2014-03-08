From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pypy broken
Date: Sat, 08 Mar 2014 09:53:51 +0000
Message-ID: <1634.c37093826@nixpkgs.nixlore.dev>
In-Reply-To: <1634@nixpkgs.nixlore.dev>
References: <1634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1634#issuecomment-37093826
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Transient failures [reported upstream](https://bugs.pypy.org/issue1702?), pypyPackages now build (small procent of them fail, but that's unrelated to pypy itself).

Darwin is not set as a supported platform anymore.
