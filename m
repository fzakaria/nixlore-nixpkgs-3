From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin x11/opengl: only copy subset of pkgconfigs
Date: Tue, 05 Nov 2013 08:04:11 +0000
Message-ID: <1165.c27753421@nixpkgs.nixlore.dev>
In-Reply-To: <1165@nixpkgs.nixlore.dev>
References: <1165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1165#issuecomment-27753421
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks a good idea. Many things on darwin were done very hastily, and it causes problem. I suppose there could be many other packages under /usr/X11.

Let's test it together with #1160 in x-updates (which has closer config to master than stdenv-updates).
