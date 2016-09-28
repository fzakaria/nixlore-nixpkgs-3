From: "palinek" <palinek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch Qt 5.4.1 to use XDG_CONFIG_DIRS in QSettings
Date: Wed, 28 Sep 2016 06:24:02 +0000
Message-ID: <7525.c250082289@nixpkgs.nixlore.dev>
In-Reply-To: <7525@nixpkgs.nixlore.dev>
References: <7525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7525#issuecomment-250082289
X-GitHub-Login: palinek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ellis finally the change was integrated into Qt (qt/qtbase@ee35fbbf526d18d5cebd425d0d36dbdc74984273, qt/qtbase@4758555f3e44af3425f0b691dc38fb40f3c9413d). Your concern about breaking internal API/ABI turned out to be not tangible.

Thanks for you work here, I was heavily inspired by it.
