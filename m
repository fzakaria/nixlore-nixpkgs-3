From: "lightbulbjim" <lightbulbjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtpass: use qt5's mkDerivation
Date: Thu, 08 Aug 2019 11:49:41 +0000
Message-ID: <66318.c519485570@nixpkgs.nixlore.dev>
In-Reply-To: <66318@nixpkgs.nixlore.dev>
References: <66318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66318#issuecomment-519485570
X-GitHub-Login: lightbulbjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please remove the custom `wrapProgram` call and supply the same arguments to
> `qtWrapperArgs`.

Thanks for the heads up. Fixed.
