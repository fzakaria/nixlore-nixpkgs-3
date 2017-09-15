From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Option to add extra entries to systemd-boot
Date: Fri, 15 Sep 2017 10:57:36 +0000
Message-ID: <21534.c329750246@nixpkgs.nixlore.dev>
In-Reply-To: <21534@nixpkgs.nixlore.dev>
References: <21534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21534#issuecomment-329750246
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@michelk if you have the EFI system partition mounted correctly in the other distro and install systemd-boot in it, it should in principle just add the entries which will then be detected by nixos's systemd-boot (or nixos's entires will be detected by the other distro's systemd-boot).
