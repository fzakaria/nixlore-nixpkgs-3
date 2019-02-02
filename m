From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package status for Anaconda Provided Packages
Date: Sat, 02 Feb 2019 19:11:33 +0000
Message-ID: <46321.c459991043@nixpkgs.nixlore.dev>
In-Reply-To: <46321@nixpkgs.nixlore.dev>
References: <46321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46321#issuecomment-459991043
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would prioritize the packages that you need. Nix already covers a huge amount of python packages in `python-packages.nix` 2,356 as of today (and more if you include applications). Personally I have found that both packages managers can coexist. I still think that nix needs more momentum for true widespread adoption. I still use conda heavily but every time I use a package I check if it is in nix and add it if not.
