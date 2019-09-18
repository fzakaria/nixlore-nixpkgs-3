From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package `gitfs` doesn't work (needs to write `/var/lib/gitfs`)
Date: Wed, 18 Sep 2019 20:10:14 +0000
Message-ID: <68986.c532846268@nixpkgs.nixlore.dev>
In-Reply-To: <68986@nixpkgs.nixlore.dev>
References: <68986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68986#issuecomment-532846268
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What user does Debian assign `/var/lib/gitfs` to? The `nix` package manager can't set permissions, but `NixOS` could... that being said from what the arch wiki says it looks like the directory is set to a specific user which makes me think upstream should allow the user to configure the directory. Also FYI I have no idea what this software is or does so uniformed opinion here.
