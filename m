From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Add ungoogled flag to enable ungoogled-chromium patches
Date: Fri, 12 Apr 2019 06:01:44 +0000
Message-ID: <51195.c482448669@nixpkgs.nixlore.dev>
In-Reply-To: <51195@nixpkgs.nixlore.dev>
References: <51195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51195#issuecomment-482448669
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually got the branch to run now https://github.com/NixOS/nixpkgs/compare/master...bendlas:chromium-ungoogled
There seem to be problems with it, as it randomly freezes and is slow on input, but it's actually running. If somebody could help find out, what's going on there, that would be awesome. Besides that issue, there is some more cleanup work to be done, and maybe even a new variant of icu to be used.

In the meantime, if you want to have a look, I put the build here https://bendlas.cachix.org/
