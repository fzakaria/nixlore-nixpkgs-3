From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] emacs: Make the application bundle name configurable
Date: Tue, 17 Dec 2019 21:54:51 +0000
Message-ID: <71459.c566766321@nixpkgs.nixlore.dev>
In-Reply-To: <71459@nixpkgs.nixlore.dev>
References: <71459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71459#issuecomment-566766321
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adisbladis No, this did not work for me, since I wasn't able to figure out how to adapt my configuration of Emacs to your solution. It claimed that `darwinAppName` wasn't a valid argument when I attempted to override my overridden `emacsWithPackages` here:

https://github.com/jwiegley/nix-config/blob/master/overlays/10-emacs.nix#L1139
