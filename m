From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC 7.6.x can't run Haddock on Darwin
Date: Thu, 20 Aug 2015 17:29:35 +0000
Message-ID: <8129.c133084268@nixpkgs.nixlore.dev>
In-Reply-To: <8129@nixpkgs.nixlore.dev>
References: <8129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8129#issuecomment-133084268
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Can we fix this by just disabling haddock on darwin for GHC < 7.10?
