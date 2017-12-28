From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS in Windows Store for Windows Subsystem for Linux (WSL)
Date: Thu, 28 Dec 2017 19:39:49 +0000
Message-ID: <30391.c354345640@nixpkgs.nixlore.dev>
In-Reply-To: <30391@nixpkgs.nixlore.dev>
References: <30391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30391#issuecomment-354345640
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS the distro relies pretty heavily on systemd to run services.  It would still be great to use `nixos-rebuild` for building the user environment and making software available, but without systemd it would be difficult to use any nixos modules that expect to run daemons or cronjobs.
