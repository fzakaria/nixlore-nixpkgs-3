From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fetcher improvements
Date: Fri, 19 Apr 2019 13:28:10 +0000
Message-ID: <59858.c484896229@nixpkgs.nixlore.dev>
In-Reply-To: <59858@nixpkgs.nixlore.dev>
References: <59858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59858#issuecomment-484896229
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed the use of `source` is by design. We definitely don't want to go back to the situation where every fetcher (and Hydra) produced incompatible store paths.
