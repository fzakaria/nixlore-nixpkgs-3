From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Fix taffybar
Date: Wed, 09 May 2018 04:06:47 +0000
Message-ID: <40186.c387614016@nixpkgs.nixlore.dev>
In-Reply-To: <40186@nixpkgs.nixlore.dev>
References: <40186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40186#issuecomment-387614016
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah doctests. Good use. I'd maybe mention that (as an example) explicitly. Yeah I want to teach *-wrapper to use response files, so that's a good approach. Cabal may in fact use them, but the wrappers need to unpack to use their black magic.
