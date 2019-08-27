From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox: Virtual machines fail to start.
Date: Tue, 27 Aug 2019 14:37:09 +0000
Message-ID: <65564.c525331055@nixpkgs.nixlore.dev>
In-Reply-To: <65564@nixpkgs.nixlore.dev>
References: <65564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65564#issuecomment-525331055
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In case this helps somebody:
> 
> I added #66725. After using `wrapQtAppsHook` to wrap every executable (and only those, not the `.so` files present in `$out/libexec`), I tried to run the virtualbox tests again (with hardening disabled), see https://github.com/flokli/nixpkgs/commits/wrapqtappshook-virtualbox .
> 
> The tests seem to not crash immediately anymore, but the virtual machines still didn't boot up. I did not yet start a machine interactively to investigate.

This works for me. Thanks!
