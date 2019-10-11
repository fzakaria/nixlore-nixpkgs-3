From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add pdfrw and pagelabels
Date: Fri, 11 Oct 2019 17:22:52 +0000
Message-ID: <69637.c541151879@nixpkgs.nixlore.dev>
In-Reply-To: <69637@nixpkgs.nixlore.dev>
References: <69637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69637#issuecomment-541151879
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not sure if this intended behavior:
```
[nix-shell:~/.cache/nix-review/pr-69637]$ termpdf.py --help
Terminal does not support reporting screen sizes via the TIOCGWINSZ ioctl
```
