From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.PyChromecast: 3.2.0 -> 3.2.1
Date: Sun, 28 Apr 2019 05:07:56 +0000
Message-ID: <60353.c487344479@nixpkgs.nixlore.dev>
In-Reply-To: <60353@nixpkgs.nixlore.dev>
References: <60353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60353#issuecomment-487344479
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless you need this change quickly, please avoid creating PR's for patch releases of Python packages that are fetched with `fetchPyPi`. Every other week or so I update all of them.
