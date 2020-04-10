From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.gmusicapi: 12.1.1 -> 13.0.0
Date: Fri, 10 Apr 2020 17:08:45 +0000
Message-ID: <84915.c612125157@nixpkgs.nixlore.dev>
In-Reply-To: <84915@nixpkgs.nixlore.dev>
References: <84915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84915#issuecomment-612125157
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 84915` [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:
- mopidy-gmusic

  4 package built:
- beets
  - python27Packages.gmusicapi
  - python37Packages.gmusicapi
  - python38Packages.gmusicapi

Also looks like they dropped python27 support in 13.0.0 according to https://pypi.org/project/gmusicapi/
