From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mfc9332cdw: init at 1.1.3-0/1.1.4-0
Date: Thu, 28 May 2020 22:50:26 +0000
Message-ID: <88914.c635649303@nixpkgs.nixlore.dev>
In-Reply-To: <88914@nixpkgs.nixlore.dev>
References: <88914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88914#issuecomment-635649303
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickHu Done. I adjusted the commit message and added the packages to all-packages.nix.

Until now I wasn't aware of all-packages.nix. To build the packages I used callPackage with nix-build and I added a line to my configuration.nix to test it.
