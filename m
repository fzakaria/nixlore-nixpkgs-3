From: "theoparis" <theoparis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PureDarwin
Date: Sun, 06 Dec 2026 03:11:38 +0000
Message-ID: <77388.c7450499279@nixpkgs.nixlore.dev>
In-Reply-To: <77388@nixpkgs.nixlore.dev>
References: <77388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77388#issuecomment-7450499279
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to see this as well, but unfortunately Nixpkgs removed x86_64 darwin support entirely. Could it be implemented as a separate platform like x86_64-puredarwin, but mapped to the -darwin llvm target to output the same kind of binary?
