From: "f--t" <f--t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: fix darwin build
Date: Sun, 28 Oct 2018 23:43:46 +0000
Message-ID: <49226.c433753646@nixpkgs.nixlore.dev>
In-Reply-To: <49226@nixpkgs.nixlore.dev>
References: <49226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49226#issuecomment-433753646
X-GitHub-Login: f--t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the build is broken on Linux too, also I'm not sure if it's related to this or not, but during the rust compilation part of the code, it seems to ignore `--cores` parameter passed to nix-build and use up all the cores available. I'm not sure if it's something with all rust builds or just firefox.
