From: "fernando-villalba" <fernando-villalba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-trek: init at 0.1.0
Date: Sun, 20 Dec 2026 21:03:51 +0000
Message-ID: <604697.c7894508967@nixpkgs.nixlore.dev>
In-Reply-To: <604697@nixpkgs.nixlore.dev>
References: <604697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604697#issuecomment-7894508967
X-GitHub-Login: fernando-villalba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the contribution! Given this package is <2 weeks old (first commit dec 9th), I would suggest closing this PR and making a PR once the project is more mature (has a userbase, has been around for some time, etc). This would be in accordance with https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package

Thanks @DieracDelta I read that guideline before opening this. The reason why I went ahead anyway is because this is a very much Nix only tool, and really the only way to meaningfully install it is by using Nix commands. Which means that without having a package in nixpkgs my only two options are asking users to either trust my third party cache or build from source (which depending on the system may involve several gigs on disk and a hefty download), both of which add enough friction that would severely affect adoption from the get-go, meaning the very reason why I can't put my package in nixpkgs could contribute to me never actually being able to put it here.

Not trying to be too pushy here, I wasn't asking for preferential treatment, I was just trying to be practical. But if this is your decision I will try and get adoption other ways and see how that goes.

Thank you for taking the time to review!
