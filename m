From: "pierrebeaucamp" <pierrebeaucamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build Go binaries with CGO disabled
Date: Thu, 14 Dec 2017 19:23:34 +0000
Message-ID: <32617.c351810290@nixpkgs.nixlore.dev>
In-Reply-To: <32617@nixpkgs.nixlore.dev>
References: <32617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32617#issuecomment-351810290
X-GitHub-Login: pierrebeaucamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I'm so sorry. Your pre-build hook works just fine. I had I typo when adding the hook to my nix expression (I wrote `prebuild` instead of `preBuild`).

Thanks for the help, your suggestion solves all of my problems. Again, I'm very sorry that I didn't pay more attention and made you trying to reproduce my issue.
