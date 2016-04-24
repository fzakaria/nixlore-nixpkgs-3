From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix fallout after splitting `nix` to multiple outputs
Date: Sun, 24 Apr 2016 18:06:47 +0000
Message-ID: <14953.c214010499@nixpkgs.nixlore.dev>
In-Reply-To: <14953@nixpkgs.nixlore.dev>
References: <14953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14953#issuecomment-214010499
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. I would have merged that already, but I haven't got to resolving (potential) phonon problems. I was even unable to make Hydra retry the download. (fetchurl had bad URL but correct hash, so hydra sees them as the same build)
