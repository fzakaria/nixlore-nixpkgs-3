From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_stage-1.nix_/_mktemp:_failed_to_create_directory_via_templa?= =?utf-8?q?te_=E2=80=98initrd-secrets.XXXXXXXXXX=E2=80=99:_Read-only_file_?= =?utf-8?q?system?=
Date: Fri, 17 Sep 2021 01:43:56 +0000
Message-ID: <73404.c921383466@nixpkgs.nixlore.dev>
In-Reply-To: <73404@nixpkgs.nixlore.dev>
References: <73404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73404#issuecomment-921383466
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on a fresh install and once again, `nixos-install` from the top doesn't work, and I have to `sudo nixos-enter`  and then execute the `nixos-install` (when inside the chroot, use `--root /`), and then it installs successfully...
