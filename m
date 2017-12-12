From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: *** abort because of serious configure-time warning from Cabal
Date: Tue, 12 Dec 2017 18:18:24 +0000
Message-ID: <32586.c351139449@nixpkgs.nixlore.dev>
In-Reply-To: <32586@nixpkgs.nixlore.dev>
References: <32586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32586#issuecomment-351139449
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Radivarig you're using the overrides wrong. You need to override whole scope. Which package are you trying to build?
