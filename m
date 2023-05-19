From: "makoConstruct" <makoConstruct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: glXChooseVisual failed
Date: Fri, 19 May 2023 03:30:29 +0000
Message-ID: <47932.c1553948316@nixpkgs.nixlore.dev>
In-Reply-To: <47932@nixpkgs.nixlore.dev>
References: <47932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47932#issuecomment-1553948316
X-GitHub-Login: makoConstruct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding driSupport32Bit fixed it for me :/

Everyone's saying this is mentioned in the wiki, I can find no mention of driSupport32Bit in either https://nixos.wiki/wiki/Steam nor https://nixos.org/nixpkgs/manual/#sec-steam-play . Even if it was mentioned, why isn't driSupport32Bit part of the config for steam?
