From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netdata: 1.10.0 -> 1.11.0
Date: Sat, 17 Nov 2018 15:06:15 +0000
Message-ID: <50459.c439623741@nixpkgs.nixlore.dev>
In-Reply-To: <50459@nixpkgs.nixlore.dev>
References: <50459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50459#issuecomment-439623741
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

backport:

[detached HEAD 74592d67f4e] netdata: 1.10.0 -> 1.11.0
 Author: Mario Rodas <marsam@users.noreply.github.com>
 Date: Wed Nov 14 11:01:41 2018 -0500
 2 files changed, 15 insertions(+), 16 deletions(-)
[detached HEAD aa31685d60b] netdata: Disable files in /etc and /var
 Date: Fri Oct 12 09:53:36 2018 +0100
 2 files changed, 90 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/tools/system/netdata/no-files-in-etc-and-var.patch
[detached HEAD 34ff87e288e] nixos/netdata: own plugins must the looked up first
 Date: Fri Oct 12 09:57:45 2018 +0100
 2 files changed, 8 insertions(+), 2 deletions(-)
