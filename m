From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Shutdown hangs forever
Date: Thu, 29 May 2014 09:58:41 +0000
Message-ID: <2780.c44516875@nixpkgs.nixlore.dev>
In-Reply-To: <2780@nixpkgs.nixlore.dev>
References: <2780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2780#issuecomment-44516875
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could be: NixOS/nixos#207

Do you see anything in the systemd journal when that happens?

If it's the same assertion failure, maybe you can add a comment to this bug report saying it still happens with systemd 212: https://bugs.freedesktop.org/show_bug.cgi?id=67427
