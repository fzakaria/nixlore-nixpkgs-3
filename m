From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support Linux audit subsystem
Date: Mon, 18 Apr 2016 13:15:02 +0000
Message-ID: <11864.c211374890@nixpkgs.nixlore.dev>
In-Reply-To: <11864@nixpkgs.nixlore.dev>
References: <11864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11864#issuecomment-211374890
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sort of, but not really. `auditd` is the traditional userland logging daemon, but it isn't strictly necessary with `journald` serving a similar purpose, with different options.

So basically, auditing is available as a module, but the daemon isn't.
