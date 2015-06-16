From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] added drive package
Date: Tue, 16 Jun 2015 13:21:30 +0000
Message-ID: <8350.c112425680@nixpkgs.nixlore.dev>
In-Reply-To: <8350@nixpkgs.nixlore.dev>
References: <8350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8350#issuecomment-112425680
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, we should probably just figure out if we can get a smooth auto-packaging mechanism for the `goPackages` system. Having said that, lots of your dependencies appear to already be in `goPackages` so this particular case doesn't seem that bad. Did anything in particular trip you up?
