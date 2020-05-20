From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.03] aws-sdk-cpp, boost: fix cmake installs
Date: Wed, 20 May 2020 00:42:33 +0000
Message-ID: <87032.c631166436@nixpkgs.nixlore.dev>
In-Reply-To: <87032@nixpkgs.nixlore.dev>
References: <87032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87032#issuecomment-631166436
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python38Packages.nixpkgs` is currently failing on 20.03:
https://hydra.nixos.org/build/118958069

The rest of this just fixes some builds.
