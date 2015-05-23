From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add makeWrapperArgs argument to buildPythonPackage
Date: Sat, 23 May 2015 19:58:11 +0000
Message-ID: <7936.c104939852@nixpkgs.nixlore.dev>
In-Reply-To: <7936@nixpkgs.nixlore.dev>
References: <7936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7936#issuecomment-104939852
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would be really nice to separate this work in two PRs:

1) documentation and semantic variables, big :+1: 

2) setEnvVar support -> I think we should just expose something like `pythonWrapperArgs = [ "--set MANPATH /"]` as a general solution to pass flags to the wrapper scripts.
