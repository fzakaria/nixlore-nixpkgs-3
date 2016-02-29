From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rely on swap.target in tests once upstream bug in systemd is fixed
Date: Mon, 29 Feb 2016 16:52:41 +0000
Message-ID: <5258.c190285727@nixpkgs.nixlore.dev>
In-Reply-To: <5258@nixpkgs.nixlore.dev>
References: <5258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5258#issuecomment-190285727
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this refers to [this line](https://github.com/NixOS/nixpkgs/blob/82af770fa6d3a6aa83eaf4fc5ef3b083401921f8/nixos/tests/installer.nix#L106); can someone uncomment it and test?
