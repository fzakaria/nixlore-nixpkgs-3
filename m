From: "rummik" <rummik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zsh: do not set ZSH prompt to the 'walters' style
Date: Sat, 24 Aug 2019 01:11:41 +0000
Message-ID: <38535.c524503974@nixpkgs.nixlore.dev>
In-Reply-To: <38535@nixpkgs.nixlore.dev>
References: <38535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38535#issuecomment-524503974
X-GitHub-Login: rummik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij I'm mainly talking about the non-standard prompt changes because that's the scope of the issue.  However, if they're creating side effects that require debugging in order to determine where they're being set, much like I was forced to do here, then yes, I think they're better used as example values rather than presets.
