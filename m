From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fish is called twice
Date: Fri, 18 Sep 2015 11:55:15 +0000
Message-ID: <9914.c141428340@nixpkgs.nixlore.dev>
In-Reply-To: <9914@nixpkgs.nixlore.dev>
References: <9914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9914#issuecomment-141428340
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Holy moley:
```
> env fish_log_forks=1 result/bin/fish
546: g_fork_count: 0
starting to read initsourcing data config
…
fork #1: Executing keepalive fork for 'echo "begin; $argv "\n" ;end <&3 3<&-" | source 3<&0'
fork #2: Executing fork for internal builtin for 'echo'
fork #3: forking for '/nix/store/r8m8d2r74dkn4amqlyhywqx30s8ycw8w-fish-2.2.0/bin/fish' in '-'
546: g_fork_count: 0
starting to read initsourcing data config
```
