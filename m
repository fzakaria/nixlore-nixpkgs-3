From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino-core: bump version from 1.0.2 to 1.0.6
Date: Sun, 12 Oct 2014 10:59:27 +0000
Message-ID: <4449.c58790306@nixpkgs.nixlore.dev>
In-Reply-To: <4449@nixpkgs.nixlore.dev>
References: <4449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4449#issuecomment-58790306
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fetching the tarball linked at the bottom of https://github.com/arduino/Arduino/releases/tag/1.0.6 relieves you from messing with revisions all together. It's still 220 MB however ;(

`fetchFromGitHub` is preferable because GitHub likes to  their tarballs sometimes and AFAIK `fetchFromGitHub` is there to normalise it, see the comment on top of `fetchzip` expression.
