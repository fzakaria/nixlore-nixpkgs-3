From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-vm-tools: 10.3.10 -> 11.0.1
Date: Mon, 13 Jan 2020 01:03:39 +0000
Message-ID: <75523.c573479232@nixpkgs.nixlore.dev>
In-Reply-To: <75523@nixpkgs.nixlore.dev>
References: <75523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75523#issuecomment-573479232
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We cannot claim `/etc/os-release` ref https://github.com/vmware/open-vm-tools/pull/35#issuecomment-226100905 for NixOS (well, we can if we do the patching on our side but it will not be accepted by upstream).

Upstream is terribly non-responsive as a proper fix was discussed in 2015 by @wmertens which to this date hasn't been even been acknowledged.
