From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Sage on nixos
Date: Tue, 08 May 2018 14:00:34 +0000
Message-ID: <39981.r118374191@nixpkgs.nixlore.dev>
In-Reply-To: <39981@nixpkgs.nixlore.dev>
References: <39981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39981#pullrequestreview-118374191
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks @timokau , it is good to see this all together. 

I went through it, and then the changes look good to me, although I am still of the opinion we should not be adding old and unmaintained packages to Nixpkgs. Therefore, if these dependencies are really needed, I suggest you move them under the scope of `sage` and out of `python-packages.nix` and `python-modules/`.
