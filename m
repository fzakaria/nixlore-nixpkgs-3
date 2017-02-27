From: "GauthierPLM" <GauthierPLM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: idea.* should use bundled JRE and not system JRE
Date: Mon, 27 Feb 2017 15:35:13 +0000
Message-ID: <23115.c282754299@nixpkgs.nixlore.dev>
In-Reply-To: <23115@nixpkgs.nixlore.dev>
References: <23115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23115#issuecomment-282754299
X-GitHub-Login: GauthierPLM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to fix this, however I don't know if I should create a separate package and share it between all idea.* software or if it's better to patch the jre/ folder (because linker path and other stuff aren't correct) ?
