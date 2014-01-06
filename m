From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python- prefix for python applications?
Date: Mon, 06 Jan 2014 22:56:32 +0000
Message-ID: <1466.c31696580@nixpkgs.nixlore.dev>
In-Reply-To: <1466@nixpkgs.nixlore.dev>
References: <1466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1466#issuecomment-31696580
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe `buildPythonPackage` should be split into `buildPythonModule` and `buildPythonApplication` that would set those few things correctly?
