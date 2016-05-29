From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker does not build with systemd 230 (unstable branch)
Date: Sun, 29 May 2016 08:19:02 +0000
Message-ID: <15796.c222348594@nixpkgs.nixlore.dev>
In-Reply-To: <15796@nixpkgs.nixlore.dev>
References: <15796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15796#issuecomment-222348594
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, why am I unable to reproduce this? I have nix.useChroot set and doing "nix-build -A docker" and "nix-shell -p docker" works just fine.
