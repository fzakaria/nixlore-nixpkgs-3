From: "cocreature" <cocreature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME keyboard shortcuts settings incomplete
Date: Sat, 30 Jun 2018 18:57:05 +0000
Message-ID: <19590.c401559715@nixpkgs.nixlore.dev>
In-Reply-To: <19590@nixpkgs.nixlore.dev>
References: <19590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19590#issuecomment-401559715
X-GitHub-Login: cocreature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Hey, have you somehow managed to get it to work using `XDG_DATA_DIRS`? (Not quite sure how to interpret your edit).

I tried messing around with that but so far I’ve only been able to break `gnome-control-center`:
```
(gnome-control-center:7609): GLib-GIO-ERROR **: 20:54:08.687: Settings schema 'org.gnome.shell.keybindings' is not installed

Trace/breakpoint trap
```
