From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] CRAN R packages, rewritten
Date: Sat, 29 Nov 2014 13:21:41 +0000
Message-ID: <5078.c64951614@nixpkgs.nixlore.dev>
In-Reply-To: <5078@nixpkgs.nixlore.dev>
References: <5078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5078#issuecomment-64951614
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated sources.nix and fixed all issues.
Most errors ware the lack of X server. Perhaps we should propagate `requireX` attribute.
