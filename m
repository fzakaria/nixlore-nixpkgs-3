From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] nix: Replace busybox-sandbox-shell with Bash
Date: Sun, 18 Mar 2018 11:15:15 +0000
Message-ID: <36669.c373989927@nixpkgs.nixlore.dev>
In-Reply-To: <36669@nixpkgs.nixlore.dev>
References: <36669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36669#issuecomment-373989927
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Busybox can be built to be not fully POSIX compliant. Some Nixpkgs builds of busybox support the `command` builtin, and I think some version of busybox-in-sandbox also uses busybox which supports this builtin (not the initial one, and propagation of the multiple approaches to the fix across branches is complicated.)
