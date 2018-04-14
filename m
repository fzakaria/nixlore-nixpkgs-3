From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools.pullImage: Skopeo pulls images by digest
Date: Sat, 14 Apr 2018 07:11:25 +0000
Message-ID: <38371.c381309424@nixpkgs.nixlore.dev>
In-Reply-To: <38371@nixpkgs.nixlore.dev>
References: <38371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38371#issuecomment-381309424
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc it seems like the ofborg builder is using Nix1 (`assert builtins.langVersion >= 5;` is failing). I'm surprised since I'm pretty sure I already used ofborg to run Nixos 18.03 tests. Do you know what is happening?
