From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: system units picked up from user path and user units picked up from system path
Date: Wed, 03 Jun 2020 20:27:09 +0000
Message-ID: <59473.c638443292@nixpkgs.nixlore.dev>
In-Reply-To: <59473@nixpkgs.nixlore.dev>
References: <59473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59473#issuecomment-638443292
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened a PR at https://github.com/NixOS/nixpkgs/pull/89441 fixing the paths in the `systemd.pc` file.

`pkgs/os-specific/linux/systemd/0005-Add-some-NixOS-specific-unit-directories.patch` already documents why we currently want to look in these paths.
