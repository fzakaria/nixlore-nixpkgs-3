From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pharo-vm: Refactor to introduce new VMs
Date: Fri, 15 Jan 2016 10:25:59 +0000
Message-ID: <12388.c171927333@nixpkgs.nixlore.dev>
In-Reply-To: <12388@nixpkgs.nixlore.dev>
References: <12388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12388#issuecomment-171927333
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `nix-env` always installs whole output paths. Maybe splitting into multiple outputs would help this; I'm not certain. NixOS's `systemPackages` do not link `lib` by default.
