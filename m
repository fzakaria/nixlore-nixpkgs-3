From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Merge pure-darwin stdenv
Date: Thu, 18 Jun 2015 07:11:30 +0000
Message-ID: <8363.c113059177@nixpkgs.nixlore.dev>
In-Reply-To: <8363@nixpkgs.nixlore.dev>
References: <8363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8363#issuecomment-113059177
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had tried to find `*impureHost*` in docs, but I failed. Still, why `/bin/sh` and a few other paths [are in there](https://github.com/NixOS/nixpkgs/pull/8363/files#diff-3c8a88619c3ca3d61eb0ce8794d9bb74R169) on all platforms, even Linux? Or do I read it wrong?
