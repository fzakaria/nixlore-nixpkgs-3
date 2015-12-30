From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sublime Text tries to use /bin/bash when executing commands for build systems
Date: Wed, 30 Dec 2015 18:05:15 +0000
Message-ID: <12011.c168046643@nixpkgs.nixlore.dev>
In-Reply-To: <12011@nixpkgs.nixlore.dev>
References: <12011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12011#issuecomment-168046643
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following changes work well for me when I use them in `~/.config/sublime-text-3/Packages/Default/exec.py`. Maybe this could be used as the patch file.

[exec.py.diff.txt](https://github.com/NixOS/nixpkgs/files/75043/exec.py.diff.txt)
