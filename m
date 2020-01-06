From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_bash_is_built_without_=E2=80=8BPGRP=5FPIPE?=
Date: Mon, 06 Jan 2020 16:47:19 +0000
Message-ID: <77055.c571214556@nixpkgs.nixlore.dev>
In-Reply-To: <77055@nixpkgs.nixlore.dev>
References: <77055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77055#issuecomment-571214556
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 I'm seeing PGRP_PIPE at least on master:

```
$ grep PGRP_PIPE $(nix-build 'https://github.com/NixOS/nixpkgs/archive/a6d0b81d28dcbd08d32f178d91fa8cdb97f5fa3f.tar.gz' -A 
bash.dev)/include/bash/config.h
#define PGRP_PIPE 1
```
