From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Fix taffybar
Date: Tue, 08 May 2018 23:44:53 +0000
Message-ID: <40186.c387576332@nixpkgs.nixlore.dev>
In-Reply-To: <40186@nixpkgs.nixlore.dev>
References: <40186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40186#issuecomment-387576332
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@IvanMalison I don't see a good solution now; this could either be fixed in stdenv (removing duplication), in cc-wrapper (adding support for argument files) or maybe somehow in Cabal. The first way is, if I understood @Ericson2314, problematic; the second is doable but still constitutes a mass rebuild. I'm not sure what could we try to do in Cabal.
