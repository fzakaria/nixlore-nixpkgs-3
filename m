From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Add erlang modules
Date: Sun, 13 Dec 2015 04:52:49 +0000
Message-ID: <11651.c164223347@nixpkgs.nixlore.dev>
In-Reply-To: <11651@nixpkgs.nixlore.dev>
References: <11651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11651#issuecomment-164223347
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gleber, typically you'll need to setup hydra yourself, which can be a bit of a headache. We've had a noble yet tentative step up by @aszlig to be Hydra's release manager, so Hydra will be incorporated into NixOS' module infrastructure (via configuration.nix). Which will automate Hydra greatly. Though you probably don't need Hydra at this stage.
