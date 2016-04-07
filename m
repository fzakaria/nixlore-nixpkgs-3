From: "micxjo" <micxjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aria2: 1.20.0 -> 1.21.0
Date: Thu, 07 Apr 2016 23:05:59 +0000
Message-ID: <14523.c207131989@nixpkgs.nixlore.dev>
In-Reply-To: <14523@nixpkgs.nixlore.dev>
References: <14523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14523#issuecomment-207131989
X-GitHub-Login: micxjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having trouble reproducing the travis failure on my 16.03 box. `nox-review pr 14523` succeeds locally (and I have `nix.useChroot = true` set). Is there something I can do to make my build environment more like the one on travis to debug this?
