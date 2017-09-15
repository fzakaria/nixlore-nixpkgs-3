From: "michelk" <michelk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Option to add extra entries to systemd-boot
Date: Fri, 15 Sep 2017 12:49:45 +0000
Message-ID: <21534.c329773422@nixpkgs.nixlore.dev>
In-Reply-To: <21534@nixpkgs.nixlore.dev>
References: <21534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21534#issuecomment-329773422
X-GitHub-Login: michelk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On debian I can't find a package `systemd-boot`

On Fri, 2017-09-15 at 03:57 -0700, Linus Heckemann wrote:
> @michelk if you have the EFI system partition mounted correctly in
> the other distro and install systemd-boot in it, it should in
> principle just add the entries which will then be detected by nixos's
> systemd-boot (or nixos's entires will be detected by the other
> distro's systemd-boot).
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub, or mute the thread.
