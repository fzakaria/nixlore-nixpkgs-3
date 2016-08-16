From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: cleanups & improvements to run on non-NixOS systems
Date: Tue, 16 Aug 2016 09:34:11 +0000
Message-ID: <17768.c240053476@nixpkgs.nixlore.dev>
In-Reply-To: <17768@nixpkgs.nixlore.dev>
References: <17768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17768#issuecomment-240053476
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why would you need `--closure`? Wouldn't building in the chroot work?
