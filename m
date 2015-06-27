From: "travisbhartwell" <travisbhartwell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atom: 0.187.0 -> 1.0.0
Date: Sat, 27 Jun 2015 22:05:13 +0000
Message-ID: <8421.c116159045@nixpkgs.nixlore.dev>
In-Reply-To: <8421@nixpkgs.nixlore.dev>
References: <8421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8421#issuecomment-116159045
X-GitHub-Login: travisbhartwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer I just did a local upgrade of the package to the recently released 1.0.0 and everything worked fine.  Seeing the `udev` error in your `~/.atom/nohup.out` makes me wonder if you updated the version of the package that is currently in master?  The changes I have made in this PR include adding a dependency on `systemd` so the udev libraries can be located.
