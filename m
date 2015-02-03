From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Update my packages
Date: Tue, 03 Feb 2015 12:36:59 +0000
Message-ID: <6107.c72643285@nixpkgs.nixlore.dev>
In-Reply-To: <6107@nixpkgs.nixlore.dev>
References: <6107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6107#issuecomment-72643285
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just push your own updates, as long as they don't cause mass rebuilds. Push only if each of them can be built with nix-build in chroot.
