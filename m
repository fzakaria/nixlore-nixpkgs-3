From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suspend to RAM does not work
Date: Wed, 29 Jan 2020 15:06:27 +0000
Message-ID: <78286.c579797734@nixpkgs.nixlore.dev>
In-Reply-To: <78286@nixpkgs.nixlore.dev>
References: <78286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78286#issuecomment-579797734
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like a Wake-on-LAN issue. You can try unloading the driver module before suspending (like [here](https://forums.fedoraforum.org/showthread.php?293457-Suspend-with-Intel-Network-adapter-broken-PM-Device-0000-00-19-0-failed-to-suspend)) or try disabling WoL (possibly through BIOS).
