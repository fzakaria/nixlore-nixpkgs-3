From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus: unable to reload configuration: Failed to open "/etc/dbus-1/system.conf"
Date: Sat, 03 Sep 2016 13:44:51 +0000
Message-ID: <16514.c244547370@nixpkgs.nixlore.dev>
In-Reply-To: <16514@nixpkgs.nixlore.dev>
References: <16514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16514#issuecomment-244547370
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(^^ I assume you meant 16.03)

Major OS upgrade without a reboot... I'm not sure it's efficient to spend much energy on that. Maybe we should mention in docs that for such large changes it's recommended to use `nixos-rebuild boot`?
