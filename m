From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.capstone: 3.0.5.post1 -> 4.0.1, redesign as wrapper package around main capstone package
Date: Sun, 05 Jan 2020 21:20:11 +0000
Message-ID: <76913.c570948877@nixpkgs.nixlore.dev>
In-Reply-To: <76913@nixpkgs.nixlore.dev>
References: <76913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76913#issuecomment-570948877
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed an extra commit fixing the `pkg-config` output. Turns out it generates `capstone.pc` during the `buildPhase` and therefore needs `PREFIX` to get it right.
