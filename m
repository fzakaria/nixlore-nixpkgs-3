From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Initial VDR integration
Date: Mon, 23 Apr 2018 20:47:49 +0000
Message-ID: <32050.c383717533@nixpkgs.nixlore.dev>
In-Reply-To: <32050@nixpkgs.nixlore.dev>
References: <32050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32050#issuecomment-383717533
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x86_64-linux: fixed the gcc-7 compatibility issue.
x86_64-darwin: Is not supported and not part of the root packages vdrBundle.vdr meta information. What else needs to be done, to pass that check?
aarch64-linux: I can only check x86_64-linux. I should restrict that packages to that platform.
