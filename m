From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: add systemd-importd
Date: Fri, 11 Oct 2019 12:19:25 +0000
Message-ID: <70352.c541040751@nixpkgs.nixlore.dev>
In-Reply-To: <70352@nixpkgs.nixlore.dev>
References: <70352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70352#issuecomment-541040751
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well bloat happens 10 MB at a time. But I don't really object to gpg in itself, the issue is everything else it drags in.

Roughly estimated +22MB in total compared to current nixos-stable `systemd-243` (I just summed up the size from the diff in https://github.com/NixOS/nixpkgs/pull/70352#issuecomment-541010887 with the regarding sign)?
