From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.Babel: Fix use of glibcLocales, skip musl tests
Date: Sun, 15 Dec 2019 03:10:57 +0000
Message-ID: <75676.c565773146@nixpkgs.nixlore.dev>
In-Reply-To: <75676@nixpkgs.nixlore.dev>
References: <75676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75676#issuecomment-565773146
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build python27Packages.Babel python3Packages.Babel pkgsMusl.python27Packages.Babel pkgsMusl.python3Packages.Babel
