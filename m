From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add tests for Sonarr, Radarr, Lidarr and Jackett
Date: Thu, 24 Jan 2019 22:19:40 +0000
Message-ID: <54559.c457379928@nixpkgs.nixlore.dev>
In-Reply-To: <54559@nixpkgs.nixlore.dev>
References: <54559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54559#issuecomment-457379928
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You also need to add them to `nixos/tests/all-tests.nix` in order to reach them via `nixosTests`
