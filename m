From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS system misconfiguration: ldconfig -p has exit status 1
Date: Mon, 22 Feb 2021 04:10:00 +0000
Message-ID: <35387.c783062146@nixpkgs.nixlore.dev>
In-Reply-To: <35387@nixpkgs.nixlore.dev>
References: <35387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35387#issuecomment-783062146
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are also hitting this issue with `playwright`, which uses `ldconfig -p` to provide the user with an error message suggesting how to install missing dependencies: https://github.com/aslushnikov/playwright/blob/2ac93f0a8bd61bdd7920629d9560e40ff1f15506/src/server/validateDependencies.ts

Reported on playwright as well: https://github.com/microsoft/playwright/issues/5501.
