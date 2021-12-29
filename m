From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_stage-1.nix_/_mktemp:_failed_to_create_directory_via_templa?= =?utf-8?q?te_=E2=80=98initrd-secrets.XXXXXXXXXX=E2=80=99:_Read-only_file_?= =?utf-8?q?system?=
Date: Wed, 29 Dec 2021 18:22:10 +0000
Message-ID: <73404.c1002723013@nixpkgs.nixlore.dev>
In-Reply-To: <73404@nixpkgs.nixlore.dev>
References: <73404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73404#issuecomment-1002723013
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, today I tried to install NixOS following [ladinu's guide](https://gist.github.com/ladinu/bfebdd90a5afd45dec811296016b2a3f) and got a similar error, but instead of `Read-only file system`, is the same issue indicated by @Shados (`No such file or directory`).

I'm going to try this with a 21.05 image I have available to see if that makes any kind of difference.

UPDATE: I didn't find the 21.05 ISO, so I followed @colemickens advice. It worked, although I'm not sure about the uninitialized /etc warnings.
