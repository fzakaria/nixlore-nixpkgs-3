From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrapQtAppsHook: wrap binaries in libexec
Date: Wed, 17 Jul 2019 00:40:40 +0000
Message-ID: <64720.c512054939@nixpkgs.nixlore.dev>
In-Reply-To: <64720@nixpkgs.nixlore.dev>
References: <64720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64720#issuecomment-512054939
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've discovered that `isQtApp` wasn't returning a non-zero exit status for dolphin's binaries.
Decided to just remove it https://github.com/NixOS/nixpkgs/pull/64720/commits/4908d382ae1eb9f618ea8745cb6794db1dba9520
