From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotNET packages
Date: Sat, 23 May 2015 12:24:39 +0000
Message-ID: <7955.c104888363@nixpkgs.nixlore.dev>
In-Reply-To: <7955@nixpkgs.nixlore.dev>
References: <7955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7955#issuecomment-104888363
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks. Some initial nitpicks, please use lower-case names in nixpkgs files:
- Paket -> paket
- Octokit -> octokit
- createNuPkgMirror.sh -> create-nupkg-mirror.sh
- and so on...

Also put all those nuget packages into a single dotnet-packages.nix.
