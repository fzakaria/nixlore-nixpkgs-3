From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add Mezzanine, a Django CMS
Date: Mon, 15 Dec 2014 11:19:52 +0000
Message-ID: <5341.c66980643@nixpkgs.nixlore.dev>
In-Reply-To: <5341@nixpkgs.nixlore.dev>
References: <5341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5341#issuecomment-66980643
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To test:

$ nix-build -A pythonPackages.mezzanine -A python33Packages.mezzanine -A python34Packages.mezzanine -A pypyPackages.mezzanine
