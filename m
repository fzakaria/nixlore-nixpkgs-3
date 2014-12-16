From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: allow adding extra modules through environment
Date: Tue, 16 Dec 2014 16:48:15 +0000
Message-ID: <5358.c67190625@nixpkgs.nixlore.dev>
In-Reply-To: <5358@nixpkgs.nixlore.dev>
References: <5358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5358#issuecomment-67190625
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman I know I can do this for a single configuration.nix. But I want to override behaviors for all configurations, especially the ones in nixos' testsuite.

I do not want to fork nixpkgs/nixos and add lines to every test configuration :)
