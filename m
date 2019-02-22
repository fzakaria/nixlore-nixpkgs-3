From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: 239.20190219 -> 241.20190221
Date: Fri, 22 Feb 2019 09:18:16 +0000
Message-ID: <56184.c466329733@nixpkgs.nixlore.dev>
In-Reply-To: <56184@nixpkgs.nixlore.dev>
References: <56184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56184#issuecomment-466329733
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bit more effort when backporting fixes. Systemd usually has a systemd-stable fork, that backports stuff and we also start pulling patches from debian, which are currently on systemd v240. And maybe missing out some features. Also I have not found something in the `NEWS` file that would be super relevant for the next release.
