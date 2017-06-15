From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.intelhex init at 2.1
Date: Thu, 15 Jun 2017 08:34:37 +0000
Message-ID: <26581.r44236176@nixpkgs.nixlore.dev>
In-Reply-To: <26581@nixpkgs.nixlore.dev>
References: <26581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26581#pullrequestreview-44236176
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

1. see the Nixpkgs manual on contributing Python packages.
2. the manual and the header of this file state where expressions should go
3. fetchPypi instead of fetchurl
4. when disabling tests, always leave a comment explaining why.
5. meta is missing
