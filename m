From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: fix unshare -r on linux >=3.19
Date: Wed, 04 Feb 2015 23:26:31 +0000
Message-ID: <6130.c72962719@nixpkgs.nixlore.dev>
In-Reply-To: <6130@nixpkgs.nixlore.dev>
References: <6130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6130#issuecomment-72962719
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy: systemd depends on util-linux (refers the binaries), so that's probably why it's mass-rebuild.

Builds and looks safe, so pushed to staging.
