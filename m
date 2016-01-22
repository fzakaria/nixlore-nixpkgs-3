From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposal: Change the default display manager
Date: Fri, 22 Jan 2016 06:33:02 +0000
Message-ID: <12516.c173824568@nixpkgs.nixlore.dev>
In-Reply-To: <12516@nixpkgs.nixlore.dev>
References: <12516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12516#issuecomment-173824568
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
That leaves us with LightDM and LXDM
```

lxde was forked to lxqt. I think the focus of the lxde people is lxqt and not lxde any more. lxdm also depends on gtk2 iirc.
The recommended display manager for lxqt is sddm.

A display manager which has not been mentioned is https://github.com/linuxmint/mdm which is a fork of gdm by the linux mint people.
