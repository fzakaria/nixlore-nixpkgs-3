From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfido2: 1.3.0 -> 1.3.1
Date: Sat, 22 Feb 2020 17:22:29 +0000
Message-ID: <80781.c589978323@nixpkgs.nixlore.dev>
In-Reply-To: <80781@nixpkgs.nixlore.dev>
References: <80781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80781#issuecomment-589978323
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you missed your macOS fixes, this still has `platforms = platforms.linux;` and doesn't pass IOKit.
