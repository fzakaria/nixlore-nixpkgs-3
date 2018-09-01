From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmission: fix AppArmor profile to include keyutils
Date: Sat, 01 Sep 2018 11:38:36 +0000
Message-ID: <45875.c417853546@nixpkgs.nixlore.dev>
In-Reply-To: <45875@nixpkgs.nixlore.dev>
References: <45875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45875#issuecomment-417853546
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it's about all libraries used, that's possible to extract e.g. from `ldd $out/bin/.transmission-daemon-wrapped`, right?
