From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pip fails to install distribute inside virtualenv
Date: Fri, 10 Oct 2014 11:20:46 +0000
Message-ID: <4452.c58642759@nixpkgs.nixlore.dev>
In-Reply-To: <4452@nixpkgs.nixlore.dev>
References: <4452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4452#issuecomment-58642759
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd recommend upgrading distribute to `0.6.49`, early versions of distribute fiddled with system packages.
