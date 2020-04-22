From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell package gi-gdkx11 fails to build
Date: Wed, 22 Apr 2020 01:07:02 +0000
Message-ID: <77588.c617488152@nixpkgs.nixlore.dev>
In-Reply-To: <77588@nixpkgs.nixlore.dev>
References: <77588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77588#issuecomment-617488152
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PierreR Yeah, @jtojnar is correct here.

The automatic Hackage updates are not done for the release branches.

However, we do still try to keep packages like Taffybar working in the release branches, so if Taffybar is broken in 20.03, please feel free to send a PR fixing it.
