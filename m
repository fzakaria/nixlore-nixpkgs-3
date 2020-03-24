From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qgis: 3.10.1 -> 3.10.4 (+ libs)
Date: Tue, 24 Mar 2020 22:29:08 +0000
Message-ID: <83317.r380742473@nixpkgs.nixlore.dev>
In-Reply-To: <83317@nixpkgs.nixlore.dev>
References: <83317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83317#pullrequestreview-380742473
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:heavy_check_mark: Diff LGTM. :+1:

:thinking: I wonder whether `proj: 6.1.1 -> 6.3.1` (currently cbb385a) and `pythonPackages.pyproj: 2.2.2 -> 2.6.0` (currently da164cb) should instead be done in a **single** commit, as one AFAIK cannot bump one without breaking the other.

:hourglass_flowing_sand: I didn't test it, yet.
