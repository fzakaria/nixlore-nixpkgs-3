From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4-volumed: no way to build with pulseaudio support?
Date: Wed, 17 May 2017 12:28:56 +0000
Message-ID: <24365.c302074679@nixpkgs.nixlore.dev>
In-Reply-To: <24365@nixpkgs.nixlore.dev>
References: <24365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24365#issuecomment-302074679
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Feeling bit silly now..

```
  pulseaudio = true;
```

in my `~/.config/nixpkgs/config.nix` sorted this one out.
