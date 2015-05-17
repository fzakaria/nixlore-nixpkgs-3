From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atom: 0.187.0 -> 0.199.0
Date: Sun, 17 May 2015 22:22:18 +0000
Message-ID: <7879.c102864779@nixpkgs.nixlore.dev>
In-Reply-To: <7879@nixpkgs.nixlore.dev>
References: <7879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7879#issuecomment-102864779
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couldn't start atom:

```
$ /nix/store/27q4ih58kwc88wsxnqzzhl7q3ljmkjng-atom-0.199.0/bin/.atom-wrapped: line 98:  5227 Aborted                 nohup "$ATOM_PATH" --executed-from="$(pwd)" --pid=$$ "$@" > "$ATOM_HOME/nohup.out" 2>&1
[5227:0518/001622:ERROR:browser_main_loop.cc(170)] Running without the SUID sandbox! See https://code.google.com/p/chromium/wiki/LinuxSUIDSandboxDevelopment for more information on developing with the sandbox on.
[5227:0518/001622:FATAL:udev_loader.cc(36)] Check failed: false. 
^C
```

Does it work on your machine?
