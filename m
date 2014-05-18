From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos default channel: use http instead of https
Date: Sun, 18 May 2014 19:50:47 +0000
Message-ID: <2688.c43449598@nixpkgs.nixlore.dev>
In-Reply-To: <2688@nixpkgs.nixlore.dev>
References: <2688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2688#issuecomment-43449598
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today I was installing on a clean HW:

```
$ sudo nixos-rebuild build --upgrade
/run/current-system/sw/bin/nix-channel: unable to check `https://nixos.org/channels/nixos-14.04'
```

After changing https to http it worked without a problem.
