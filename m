From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add tests for Sonarr, Radarr, Lidarr and Jackett
Date: Fri, 25 Jan 2019 06:15:12 +0000
Message-ID: <54559.c457467848@nixpkgs.nixlore.dev>
In-Reply-To: <54559@nixpkgs.nixlore.dev>
References: <54559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54559#issuecomment-457467848
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You also need to add them to `nixos/tests/all-tests.nix` in order to reach them via `nixosTests`

Fixed



> > I haven't seen breakage yet, but I'm always a bit scared when it comes to these three.
> 
> I feel the same way about these. Mind adding one for jackett also?
> It should be pretty similar.

Wasn't aware of that packet, but I've added a test for it as well :)
