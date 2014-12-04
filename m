From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] CRAN R packages, rewritten
Date: Thu, 04 Dec 2014 18:29:00 +0000
Message-ID: <5078.c65678557@nixpkgs.nixlore.dev>
In-Reply-To: <5078@nixpkgs.nixlore.dev>
References: <5078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5078#issuecomment-65678557
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Filing an upstream bug report turns out to be surprisingly difficult. It's a little unclear who the canonical source of that package is, really.

IMHO, the `flock` call should wrap the `find_free_servernum` bit, but not the entire script. Then the `-a` option would do the right thing.
