From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tiny Mouse Cursor in with HiDPI screen in clion/intellij/...
Date: Sat, 12 Nov 2022 10:20:33 +0000
Message-ID: <45942.c1312447446@nixpkgs.nixlore.dev>
In-Reply-To: <45942@nixpkgs.nixlore.dev>
References: <45942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45942#issuecomment-1312447446
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing as #50344 has been fixed and the default cursor is also now scaled automatically if `services.xserver.dpi` and `hardware.video.hidpi.enable` are set.
