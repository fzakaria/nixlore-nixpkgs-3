From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ratox: 0.2.1 -> 0.4
Date: Fri, 08 Dec 2017 09:54:27 +0000
Message-ID: <32417.c350222094@nixpkgs.nixlore.dev>
In-Reply-To: <32417@nixpkgs.nixlore.dev>
References: <32417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32417#issuecomment-350222094
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe propagatedBuildInputs only apply to python packages.

No, it works for plain mkDerivation too.
You can check it by reverting those lines and compiling ratox.
It will fail.
