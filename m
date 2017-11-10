From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam can't find 32-bit libraries
Date: Fri, 10 Nov 2017 20:21:38 +0000
Message-ID: <31384.c343576121@nixpkgs.nixlore.dev>
In-Reply-To: <31384@nixpkgs.nixlore.dev>
References: <31384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31384#issuecomment-343576121
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I may have been misunderstood. What I meant is not "native" Steam Runtime (composed from NixOS libraries) but not using our Steam Runtime build at all. You can achieve it by e.g. commenting out `export STEAM_RUNTIME` in `chrootenv.nix`.
