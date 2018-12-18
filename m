From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fish: generate autocompletions from man pages
Date: Tue, 18 Dec 2018 10:01:28 +0000
Message-ID: <52464.c448164582@nixpkgs.nixlore.dev>
In-Reply-To: <52464@nixpkgs.nixlore.dev>
References: <52464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52464#issuecomment-448164582
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you.
Last problem is that I'm getting this output and I cannot figure out where those two lines in the middle are coming from:
```
building '/nix/store/ypk9z7pj7cgswyv1j4k7j57x9mriakdh-youtube-dl-2018.11.07-fish-completions.drv'...
building '/nix/store/i6zgwdqnyj1qhycfanxpsqnzck7dlql8-system-fish-completions.drv'...
uptime.fish: /nix/store/17fcq24gs736khpsx70pvn90nqpifyxl-coreutils-8.29-fish-completions/uptime.fish
kill.fish: /nix/store/17fcq24gs736khpsx70pvn90nqpifyxl-coreutils-8.29-fish-completions/kill.fish
building '/nix/store/p4gal0f9vmnbfsnasjqxssvxgky6mhyl-etc.drv'...
building '/nix/store/8fjrgary8pjkhplip3wwk19gqd2jr40p-nixos-system-bismuth-18.09.1676.7e88992a8c7.drv'...
```
Ideally they'd be suppressed...

EDIT: Solved.
