From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pylibgen: 2.0.1 -> 2.0.2
Date: Fri, 09 Aug 2019 22:00:37 +0000
Message-ID: <66242.c520077641@nixpkgs.nixlore.dev>
In-Reply-To: <66242@nixpkgs.nixlore.dev>
References: <66242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66242#issuecomment-520077641
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

moved the pre-commit package from being an application under git-and-tools, to a proper python packages (supports python{2.7,3.5,3.6,3.7} now), then used the "python3Packages.toPythonApplication" function to import it back under the git-and-tools namespace. Also added an alias for it under all-packages to the gitAndTools.pre-commit package.

pylibgen now builds with python3.{6,7}
