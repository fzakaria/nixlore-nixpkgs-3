From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: idea-ultimate: idea fails to start when hidpi mode is enabled
Date: Sat, 09 Jan 2016 22:42:16 +0000
Message-ID: <12228.c170288381@nixpkgs.nixlore.dev>
In-Reply-To: <12228@nixpkgs.nixlore.dev>
References: <12228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12228#issuecomment-170288381
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jgillich Could you try, if Idea works for you with 

```
xrandr --dpi 192 && idea-ultimate
```

My issue with hidpi-support not activating was probably wrong dpi for xserver (still figuring out, how to configure it for nixos), but forcing dpi like that makes my Idea crash with stack trace. I don't know enough about Java frameworks to know if it's a bug in Idea or bug in idea build in nixos.
