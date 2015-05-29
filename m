From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Test suites and working OSX builds for numpy and scipy
Date: Fri, 29 May 2015 17:43:03 +0000
Message-ID: <8045.c106883347@nixpkgs.nixlore.dev>
In-Reply-To: <8045@nixpkgs.nixlore.dev>
References: <8045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8045#issuecomment-106883347
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll need to make one small fix (need to replace `atlasWithLapack` with `pkgs.atlasWithLapack`). Numpy built just now; once the scipy build finishes I think it'll be good to go.

Are you OK with merging #8042?
