From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protontricks: init at 1.2.3
Date: Thu, 18 Jul 2019 23:26:00 +0000
Message-ID: <64705.c513030520@nixpkgs.nixlore.dev>
In-Reply-To: <64705@nixpkgs.nixlore.dev>
References: <64705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64705#issuecomment-513030520
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse I don't think the build will succeed if it's running it directly from master. I had to set `gstreamerSupport = false` in pkgs/top-level/wine-packages.nix to work around a build issue with qt5.
