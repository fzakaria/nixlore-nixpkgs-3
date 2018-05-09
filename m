From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Fix taffybar
Date: Wed, 09 May 2018 19:49:10 +0000
Message-ID: <40186.c387854656@nixpkgs.nixlore.dev>
In-Reply-To: <40186@nixpkgs.nixlore.dev>
References: <40186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40186#issuecomment-387854656
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Nice! That leaves us only with a libdbusmenu GTK propagation patch and some way to fix taffybar. I'm testing response files patch for cc-wrapper now, if that doesn't help I'll try `crossConfig = true` too. @Ericson2314 what _is_ this flag? I mean, what are the other possible consequences if we enable it for the whole Haskell builder?
