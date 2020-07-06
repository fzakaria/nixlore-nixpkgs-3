From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.ihatemoney: 4.1 -> 4.2
Date: Mon, 06 Jul 2020 10:49:39 +0000
Message-ID: <85023.c654159967@nixpkgs.nixlore.dev>
In-Reply-To: <85023@nixpkgs.nixlore.dev>
References: <85023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85023#issuecomment-654159967
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, lacking any feedback I will just assume its fine. Please add the `python.pkgs` prefix to https://github.com/NixOS/nixpkgs/pull/85023/commits/ebc28de6a9001052abdc6bd6141ce0c228275d41, then this should be good to go.

I would still prefer to avoid hardcoding the `debts` rev to enable automatic updates, but If you as the maintainer want to stay on top of updates manually, that is your call.
