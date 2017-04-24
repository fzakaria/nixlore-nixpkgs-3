From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radeon-profile: init at 20161221
Date: Mon, 24 Apr 2017 02:51:28 +0000
Message-ID: <24359.c296512964@nixpkgs.nixlore.dev>
In-Reply-To: <24359@nixpkgs.nixlore.dev>
References: <24359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24359#issuecomment-296512964
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ttuegel is makeQtWrapper required even if a package is build from source?

Yes, absolutely. Especially if the package is built from source.

It will sometimes work without it, e.g. if you are running from KDE.
