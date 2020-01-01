From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetry2nix: init at 1.1.0
Date: Wed, 01 Jan 2020 11:40:38 +0000
Message-ID: <76646.c570046294@nixpkgs.nixlore.dev>
In-Reply-To: <76646@nixpkgs.nixlore.dev>
References: <76646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76646#issuecomment-570046294
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could also use poetry2nix to maintain the current python packages set.

The more we can move towards pure data in nixpkgs, the more it will allow us to write higher-level tooling to automate all the grunt work. In the future, GitHub will be mostly used by bots talking to each-other while we sip margaritas at the beach (or do other more interesting things than manual dependency resolution).
