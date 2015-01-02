From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: fix rtcwake(8) to search $PATH for shutdown(8)
Date: Fri, 02 Jan 2015 10:10:25 +0000
Message-ID: <5523.c68517444@nixpkgs.nixlore.dev>
In-Reply-To: <5523@nixpkgs.nixlore.dev>
References: <5523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5523#issuecomment-68517444
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`rtcwake` calls 'shutdown' as `root`? How can it do that (unless it has been run by `root` itself)?
