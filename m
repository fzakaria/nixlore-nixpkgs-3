From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ATI driver trouble
Date: Sun, 30 Jun 2013 20:07:05 +0000
Message-ID: <687.c20254383@nixpkgs.nixlore.dev>
In-Reply-To: <687@nixpkgs.nixlore.dev>
References: <687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/687#issuecomment-20254383
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes we could go for a drink/lunch, will write you on irc. Btw, will you go to nixos sprint?

Is this necessary?

```
hardware.firmware = [ pkgs.radeonR600 pkgs.radeonR700 ];
```

As far as i know ati_unfree provides it-s own firmwares and these are opensource ones.

What's the output from xorg log when you run with 3.4 and 3.8 kernels. Same as before? What do you think is the actual problem? Is fgrlx_dri.si really found and is it the right version?
