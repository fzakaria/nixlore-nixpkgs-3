From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-container tool is broken if $NIXOS_CONFIG environment variable is set
Date: Sat, 25 Feb 2017 14:30:38 +0000
Message-ID: <22948.c282487425@nixpkgs.nixlore.dev>
In-Reply-To: <22948@nixpkgs.nixlore.dev>
References: <22948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22948#issuecomment-282487425
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also not able to reproduce this.

But why would the container even wait for a boot device or the wireless interface? I also noticed:
```
Feb 19 10:28:39 latitude container foo[3214]: Set hostname to <latitude>.
```
@peti Is latitude the hostname of your host system and thus the host config used in the container somehow?
