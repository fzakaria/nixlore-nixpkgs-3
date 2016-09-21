From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Losing audio on the host when VirtualBox is installed
Date: Wed, 21 Sep 2016 08:35:44 +0000
Message-ID: <15005.c248547113@nixpkgs.nixlore.dev>
In-Reply-To: <15005@nixpkgs.nixlore.dev>
References: <15005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15005#issuecomment-248547113
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lapp0 can you also paste `$ lspci -nn`?

Also, does the workaround help for you: `sudo modprobe snd_hda_intel`?
