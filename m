From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keybase fails to start
Date: Mon, 04 Nov 2019 08:56:29 +0000
Message-ID: <72324.c549265686@nixpkgs.nixlore.dev>
In-Reply-To: <72324@nixpkgs.nixlore.dev>
References: <72324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72324#issuecomment-549265686
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder though what's even the intention behind this. If it's to prevent from running as root, then it should be just `!root`.
