From: "cizra" <cizra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser's Qt version is out of sync
Date: Thu, 16 May 2019 17:53:46 +0000
Message-ID: <61492.c493168925@nixpkgs.nixlore.dev>
In-Reply-To: <61492@nixpkgs.nixlore.dev>
References: <61492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61492#issuecomment-493168925
X-GitHub-Login: cizra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl you're right, adding qt5.qtbase explicitly to `environment.systemPackages` fixes the crash on startup. Thank you. Should I make a PR with q5.qtbase in explicit dependencies of qutebrowser?

It works very poorly, though — "Renderer process crashed" left and right, but that's a separate issue.
