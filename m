From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python- prefix for python applications?
Date: Mon, 06 Jan 2014 22:01:04 +0000
Message-ID: <1466.c31692010@nixpkgs.nixlore.dev>
In-Reply-To: <1466@nixpkgs.nixlore.dev>
References: <1466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1466#issuecomment-31692010
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say applications live outside of `pythonPackages` without namePrefix and thus are only packaged for our stable. I have this on todo list for a long time. It's something that needs to be documented and done :)
