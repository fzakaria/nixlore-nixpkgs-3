From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra-cli: init at 0.2.0
Date: Wed, 09 Oct 2019 12:09:23 +0000
Message-ID: <67680.c539972351@nixpkgs.nixlore.dev>
In-Reply-To: <67680@nixpkgs.nixlore.dev>
References: <67680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67680#issuecomment-539972351
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hm, it seems `cargoSha256` was no longer correct when Hydra built it: https://hydra.nixos.org/build/102205464/nixlog/2
I don't really know how this possible. Did the rust community update in place a dependency?
Anyway, i'm submitting a PR with the correct hash.
