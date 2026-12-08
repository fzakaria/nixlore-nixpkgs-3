From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initrd-network service: stop networking before stage-2
Date: Tue, 08 Dec 2026 16:13:18 +0000
Message-ID: <62297.c7523075021@nixpkgs.nixlore.dev>
In-Reply-To: <62297@nixpkgs.nixlore.dev>
References: <62297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62297#issuecomment-7523075021
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing as stale / superseded. This targets scripted stage-1 networking, which has been removed, and the same need is now covered by boot.initrd.network.flushBeforeStage2
