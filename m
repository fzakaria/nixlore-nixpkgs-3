From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autojump: rework
Date: Sat, 27 Oct 2018 15:22:35 +0000
Message-ID: <40725.c433629780@nixpkgs.nixlore.dev>
In-Reply-To: <40725@nixpkgs.nixlore.dev>
References: <40725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40725#issuecomment-433629780
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I added programs.bash.interactiveShellInit = "source /run/current-system/sw/share/autojump/autojump.bash"; to my configuration and it seems to work

On 18.09 I instead had to `source "/run/current-system/sw/share/bash-completion/completions/autojump.bash"`.  It is unfortunate `autojump-share` was removed and this PR was merged without apparently being tested on bash at all.
