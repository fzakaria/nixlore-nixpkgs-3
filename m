From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd: missing systemd units proc-sys-fs-binfmt_misc.mount
Date: Wed, 13 May 2020 14:34:48 +0000
Message-ID: <87687.c628031342@nixpkgs.nixlore.dev>
In-Reply-To: <87687@nixpkgs.nixlore.dev>
References: <87687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87687#issuecomment-628031342
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@datafoo Can you see if https://github.com/NixOS/nixpkgs/pull/87742 fixes this for you? You might want to reboot, to make sure the mount isn't active.

Also, do you use any binfmt stuff?
