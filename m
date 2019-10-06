From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geant4: 10.4.1 -> 10.5.1
Date: Sun, 06 Oct 2019 20:04:43 +0000
Message-ID: <70535.c538782693@nixpkgs.nixlore.dev>
In-Reply-To: <70535@nixpkgs.nixlore.dev>
References: <70535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70535#issuecomment-538782693
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@OmnipotentEntity The datasets are designed to work from `nix-shell` and from within nix builds. There is nothing put in place to make them automatically work in the static user environments (like `nix-env` or NixOS `systemPackages`).
