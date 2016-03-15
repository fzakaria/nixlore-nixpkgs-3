From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matplotlib: declare missing runtime packages
Date: Tue, 15 Mar 2016 23:01:22 +0000
Message-ID: <13939.c197061219@nixpkgs.nixlore.dev>
In-Reply-To: <13939@nixpkgs.nixlore.dev>
References: <13939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13939#issuecomment-197061219
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, and to get it working, try e.g.:
`nix-shell -p python27Packages.matplotlib python27Packages.ipython python27Packages.pytest`
