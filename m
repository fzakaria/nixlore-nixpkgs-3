From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Csu: fix build with CoreFoundation
Date: Wed, 22 Nov 2017 00:45:58 +0000
Message-ID: <31917.c346207874@nixpkgs.nixlore.dev>
In-Reply-To: <31917@nixpkgs.nixlore.dev>
References: <31917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31917#issuecomment-346207874
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose we want to stage it as soon as you [darwin maintainers] think it's ready.  The failure would block nixpkgs-unstable channel, so we most likely want a fix before we merge to master, even if it causes a mass rebuild.
