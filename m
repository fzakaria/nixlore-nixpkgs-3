From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add makeWrapperArgs argument to buildPythonPackage
Date: Sun, 24 May 2015 09:08:36 +0000
Message-ID: <7936.c104995736@nixpkgs.nixlore.dev>
In-Reply-To: <7936@nixpkgs.nixlore.dev>
References: <7936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7936#issuecomment-104995736
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adnelson but `wrapPython` is using `makeWrapper`, hiding that away does more trouble than good. I'd really be happy to see docs about `makeWrapper` arguments
