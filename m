From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] (JavaFXSceneBuilder): Init at version 2
Date: Sun, 05 Jan 2020 00:10:32 +0000
Message-ID: <51564.r338375102@nixpkgs.nixlore.dev>
In-Reply-To: <51564@nixpkgs.nixlore.dev>
References: <51564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51564#pullrequestreview-338375102
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Currently this package is causing an evaluation error with ofborg. So that needs to be resolved.

The library issue looks similar to what is going on here: https://github.com/NixOS/nixpkgs/blob/9842c4b1076a2f54de5e9a81fd91b2b91b1d051e/pkgs/applications/audio/spotify/default.nix#L126
