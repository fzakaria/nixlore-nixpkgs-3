From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-desktop-portal-wlr: init at 0.1.0
Date: Mon, 18 May 2020 02:17:15 +0000
Message-ID: <83485.c629909563@nixpkgs.nixlore.dev>
In-Reply-To: <83485@nixpkgs.nixlore.dev>
References: <83485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83485#issuecomment-629909563
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wlroots 0.10.1 and pipewire 0.3.2 are now in unstable, so you can rebase this pull request. The failure on aarch64-linux looks like a problem in a dependency, so that should be fixed on rebase (though I don't have any aarch64 hardware to test with yet).
