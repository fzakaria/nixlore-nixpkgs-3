From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Elm 0.19
Date: Sat, 25 Aug 2018 09:47:00 +0000
Message-ID: <45448.c415957328@nixpkgs.nixlore.dev>
In-Reply-To: <45448@nixpkgs.nixlore.dev>
References: <45448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45448#issuecomment-415957328
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've already got a fix!  I partially reverted one of your commits (https://github.com/arianvp/nixpkgs/commit/37d40665bbd7ae15dda5d9d6ee4a866535262eb9)

I also updated the  `elm-format` package and removed the `elm-interface-to-json` package

https://github.com/arianvp/nixpkgs/tree/elm-0.19-wip

https://github.com/arianvp/nixpkgs/commit/14f0861d69ee6ec5537d94ea7ed52411e1180faa
