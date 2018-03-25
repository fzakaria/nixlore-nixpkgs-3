From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kernel: nf_conntrack: table full, dropping packet
Date: Sun, 25 Mar 2018 16:33:09 +0000
Message-ID: <12987.c375983709@nixpkgs.nixlore.dev>
In-Reply-To: <12987@nixpkgs.nixlore.dev>
References: <12987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12987#issuecomment-375983709
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The description of the NixOS option `networking.firewall.connectionTrackingModules` says:

>Connection tracking is disabled by default.

Added in https://github.com/NixOS/nixpkgs/commit/8322a12ef2ce6ea5a239b2221aa6f9a2fe84d904 by @fpletz.

So is this issue resolved?
