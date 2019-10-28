From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.09] firefox: mark as insecure and remove myself as maintainer
Date: Mon, 28 Oct 2019 12:08:38 +0000
Message-ID: <72126.c546917573@nixpkgs.nixlore.dev>
In-Reply-To: <72126@nixpkgs.nixlore.dev>
References: <72126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72126#issuecomment-546917573
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- the release ISO's rely on firefox, so they would have to use the ESR version
- I think the `pkgs/top-level/release.nix` needs to be updated to rely on the `firefox-esr` as well
