From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xf86inputlibinput: Split dev output
Date: Mon, 27 Nov 2017 13:40:13 +0000
Message-ID: <30888.c347184118@nixpkgs.nixlore.dev>
In-Reply-To: <30888@nixpkgs.nixlore.dev>
References: <30888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30888#issuecomment-347184118
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg Also I can't actually reference `dev` output for some reason:

```
$ nix-build ~/Projects/nixpkgs/ -A xorg.xf86inputlibinput.dev
error: attribute ‘dev’ in selection path ‘xorg.xf86inputlibinput.dev’ not found
```
