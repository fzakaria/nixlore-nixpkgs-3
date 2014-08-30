From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] MariaDB on OS X
Date: Sat, 30 Aug 2014 15:15:16 +0000
Message-ID: <2453.c53961108@nixpkgs.nixlore.dev>
In-Reply-To: <2453@nixpkgs.nixlore.dev>
References: <2453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2453#issuecomment-53961108
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe drop this unneeded file removal? This is a visible change even on non-MacOS X, without it I would just merge the PR if you tested it and it does the declared job on MacOS.
