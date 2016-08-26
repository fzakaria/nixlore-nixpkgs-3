From: "palinek" <palinek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch Qt 5.4.1 to use XDG_CONFIG_DIRS in QSettings
Date: Fri, 26 Aug 2016 05:03:58 +0000
Message-ID: <7525.c242631224@nixpkgs.nixlore.dev>
In-Reply-To: <7525@nixpkgs.nixlore.dev>
References: <7525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7525#issuecomment-242631224
X-GitHub-Login: palinek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I missed your comment about QStandardPaths::standardLocation yesterday. I'll try to look at it more later, but I've got to run at the moment -- my vacation schedule is pretty tight!

It does not matter anymore. I've changed that to use just the `QStandardPaths::standardLocations` (and strip the first one...)
