From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fix electrum dependencies
Date: Tue, 30 May 2017 18:11:45 +0000
Message-ID: <26251.c304962143@nixpkgs.nixlore.dev>
In-Reply-To: <26251@nixpkgs.nixlore.dev>
References: <26251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26251#issuecomment-304962143
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you move each of these expressions to new files as described in the header of `python-packages.nix`. That will make future updating easier as well.
