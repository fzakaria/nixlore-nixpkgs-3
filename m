From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Albert help request]: open file with nautilus instead of chrome
Date: Sat, 06 May 2017 15:25:31 +0000
Message-ID: <25556.c299646909@nixpkgs.nixlore.dev>
In-Reply-To: <25556@nixpkgs.nixlore.dev>
References: <25556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25556#issuecomment-299646909
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, that should have been:

```
$ xdg-mime default org.gnome.Nautilus.desktop inode/directory 
```

Does this make any difference at all? Seems to work on my xmonad set up but otherwise I'm unsure what could be the issue :-(.
