From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] modules: optionSet -> submodule
Date: Tue, 13 Sep 2016 04:11:11 +0000
Message-ID: <18511.c246568492@nixpkgs.nixlore.dev>
In-Reply-To: <18511@nixpkgs.nixlore.dev>
References: <18511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18511#issuecomment-246568492
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update:
- Fixed the problem with network-interfaces
- added networkd
- added systemd
- enabled deprecation message

I tested this PR with some test configurations and `nixos-rebuild build-vm`, and there was no problem.
