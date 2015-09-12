From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nixos-rebuild switch" (seemingly) kills networking
Date: Sat, 12 Sep 2015 19:10:29 +0000
Message-ID: <9821.c139810268@nixpkgs.nixlore.dev>
In-Reply-To: <9821@nixpkgs.nixlore.dev>
References: <9821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9821#issuecomment-139810268
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reloading dbus is worrying because afaik that will completely break systemd.

On Sat, Sep 12, 2015, 06:49 Bjørn Forsman notifications@github.com wrote:

> The default one, openssh.
> 
> I have an ssh alias that runs screen inside the ssh session. (But I don't
> think that is relevant.)
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/9821#issuecomment-139772302.
