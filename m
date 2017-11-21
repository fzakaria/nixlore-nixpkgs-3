From: "Mounium" <Mounium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Chemistry-related commits, jmol init, bumped pymol, avogadro and tidied up all-packages.nix
Date: Tue, 21 Nov 2017 11:16:03 +0000
Message-ID: <31876.c345995851@nixpkgs.nixlore.dev>
In-Reply-To: <31876@nixpkgs.nixlore.dev>
References: <31876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31876#issuecomment-345995851
X-GitHub-Login: Mounium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previous version of avogadro didn't build on current master (it said that `libX11.so.6: No such file or directory ` even though ldd displayed a nix store entry), so I bumped it to a newer version. It uses eigen3_3.
