From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_stage-1.nix_/_mktemp:_failed_to_create_directory_via_templa?= =?utf-8?q?te_=E2=80=98initrd-secrets.XXXXXXXXXX=E2=80=99:_Read-only_file_?= =?utf-8?q?system?=
Date: Fri, 25 Dec 2020 18:48:01 +0000
Message-ID: <73404.c751281158@nixpkgs.nixlore.dev>
In-Reply-To: <73404@nixpkgs.nixlore.dev>
References: <73404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73404#issuecomment-751281158
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting bitten by this as well, trying to install initrd secrets via a remote-deploy method that doesn't really let me control CWD.
