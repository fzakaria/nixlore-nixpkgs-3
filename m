From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: shellcheck fixes
Date: Fri, 18 Mar 2016 21:32:48 +0000
Message-ID: <14031.c198551832@nixpkgs.nixlore.dev>
In-Reply-To: <14031@nixpkgs.nixlore.dev>
References: <14031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14031#issuecomment-198551832
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess, you only need to make shellcheck run as part of the release.nix process, and we should be good to get this as a permanent linter.
