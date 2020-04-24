From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] pythonPackages.stem: unbroken at 1.8.0
Date: Fri, 24 Apr 2020 19:55:47 +0000
Message-ID: <85642.c619211674@nixpkgs.nixlore.dev>
In-Reply-To: <85642@nixpkgs.nixlore.dev>
References: <85642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85642#issuecomment-619211674
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @drewrisinger The test suite is passing. Patching is unnecessary because the bug was fixed in 1.8.0.

Ok, that's not what I understood from the header.
@GrahamcOfBorg build python27Packages.stem python37Packages.stem python38Packages.stem
