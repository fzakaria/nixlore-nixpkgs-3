From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: netlify-cli init at 2.59.1
Date: Sat, 30 May 2020 18:37:52 +0000
Message-ID: <80770.c636368564@nixpkgs.nixlore.dev>
In-Reply-To: <80770@nixpkgs.nixlore.dev>
References: <80770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80770#issuecomment-636368564
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@prusnak I've updated this to use the new scheme. Added it to `node-packages.json` and used `generate.sh`. It builds on `nodePackages` and `nodePackages_latest`.

@utdemir in regard to adding a top-level package, this is the only node package I've contributed, so I'll defer to someone who's more familiar with nixpkgs and node packages.
