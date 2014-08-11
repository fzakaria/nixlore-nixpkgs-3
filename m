From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nix-collect-garbage -d" should also cleanup boot entries
Date: Mon, 11 Aug 2014 14:15:46 +0000
Message-ID: <3542.c51785527@nixpkgs.nixlore.dev>
In-Reply-To: <3542@nixpkgs.nixlore.dev>
References: <3542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3542#issuecomment-51785527
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem is that `nix-collect-garbage` is a Nix tool so it knows nothing about NixOS.
