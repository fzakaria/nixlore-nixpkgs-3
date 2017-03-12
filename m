From: "VlachJosef" <VlachJosef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: fix issue #23794
Date: Sun, 12 Mar 2017 19:30:16 +0000
Message-ID: <23795.c285968761@nixpkgs.nixlore.dev>
In-Reply-To: <23795@nixpkgs.nixlore.dev>
References: <23795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23795#issuecomment-285968761
X-GitHub-Login: VlachJosef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat thanks for proper fix.

@peti @bennofs given the meaning of `intersect` is not so obvious and it is really important, it would be nice to put some explanation about it into `configuration-nix` for future readers.
