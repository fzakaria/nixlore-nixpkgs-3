From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.25.1 -> 2.26.1
Date: Fri, 17 Apr 2020 06:45:59 +0000
Message-ID: <85263.c615073927@nixpkgs.nixlore.dev>
In-Reply-To: <85263@nixpkgs.nixlore.dev>
References: <85263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85263#issuecomment-615073927
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`release-*` are the branches we push to.  After builds finish, tests succeed, etc. the "channel" branches `nixos-*` are bumped (or not); these used to live in the separate `nixpkgs-channels` repo.  Some more information about the process is linked from https://status.nixos.org/
