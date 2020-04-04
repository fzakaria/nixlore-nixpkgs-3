From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pueue: 0.2.1 -> 0.3.0
Date: Sat, 04 Apr 2020 07:04:22 +0000
Message-ID: <84229.r387674883@nixpkgs.nixlore.dev>
In-Reply-To: <84229@nixpkgs.nixlore.dev>
References: <84229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84229#pullrequestreview-387674883
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works on NixOS unstable:
```
[nix-shell:~/.cache/nixpkgs-review/pr-84229-1/results/pueue/bin]$ ./pueued &
[1] 22348

[nix-shell:~/.cache/nixpkgs-review/pr-84229-1/results/pueue/bin]$ ./pueue add -- ls
New task added.

[nix-shell:~/.cache/nixpkgs-review/pr-84229-1/results/pueue/bin]$ ./pueue log
Task 0 with exit code 0
Command: ls
Path: /nix/store/jprvvz4a8gfglidspjbd092zmkvyk4na-pueue-0.3.0/bin
End: Sat, 04 Apr 2020 09:01:14 +0200
Std_out:
pueue
pueued
```

Reviewed-by: Emantor <Emantor@users.noreply.github.com>
