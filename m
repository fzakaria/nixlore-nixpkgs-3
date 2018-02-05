From: "4e6" <4e6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell modules: Make 17.09 forwards compatible
Date: Mon, 05 Feb 2018 15:37:45 +0000
Message-ID: <34557.c363121605@nixpkgs.nixlore.dev>
In-Reply-To: <34557@nixpkgs.nixlore.dev>
References: <34557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34557#issuecomment-363121605
X-GitHub-Login: 4e6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah could you do buildHaskellPackages ? null instead?

But it is a required argument, it should never be null. What's wrong with the ellipsis?
