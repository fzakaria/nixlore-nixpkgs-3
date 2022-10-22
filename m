From: "raindev" <raindev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-gpt-auto-generator fails when switching configurations
Date: Sat, 22 Oct 2022 22:49:11 +0000
Message-ID: <35681.c1287938868@nixpkgs.nixlore.dev>
In-Reply-To: <35681@nixpkgs.nixlore.dev>
References: <35681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35681#issuecomment-1287938868
X-GitHub-Login: raindev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still happens to me on a Raspberry Pi 4 ZFS root install with systemd 250. I'm not sure if this is a problem of NixOS really. Maybe the sensible thing would be to disable systemd-gpt-auto-generator by default. NixOS generates mount points explicitly itself, I don't think the systemd generator is useful in the general case.
