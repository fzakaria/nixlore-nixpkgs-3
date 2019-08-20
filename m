From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.peewee: 3.9.6 -> 3.10.0
Date: Tue, 20 Aug 2019 19:04:51 +0000
Message-ID: <67078.r277378252@nixpkgs.nixlore.dev>
In-Reply-To: <67078@nixpkgs.nixlore.dev>
References: <67078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67078#pullrequestreview-277378252
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM
pwiz executable seems to work.

the cozy executable seems to act strange, but I don't think it's related to this PR.
```
[nix-shell:~/.cache/nix-review/pr-67078-1]$ ./results/cozy/bin/cozy --help

** (gst-plugin-scanner:6757): CRITICAL **: 11:53:44.834: Couldn't g_module_open libpython. Reason: /nix/store/2zqdjd1xrg4nljkkxi9mw6bgy132rz1x-python3-3.7.4/lib/python3.7/config-3.7m-x86_64-linux-gnu/libpython3.7m.so: cannot open shared object file: No such file or directory
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
