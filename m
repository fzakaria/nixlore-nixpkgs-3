From: "emanueleperuffo" <emanueleperuffo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: login manager (slim, lightdm) does not start the window manager
Date: Fri, 21 Apr 2017 14:05:07 +0000
Message-ID: <25068.c296199669@nixpkgs.nixlore.dev>
In-Reply-To: <25068@nixpkgs.nixlore.dev>
References: <25068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25068#issuecomment-296199669
X-GitHub-Login: emanueleperuffo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gnome user here experiencing the same issue.

@aKriJcz's quick fix works with

```
echo gnome-shell > ~/.xsession
chmod +x ~/.xsession
```

However it doesn't work with
```
echo gnome-shell --wayland > ~/.xsession
chmod +x ~/.xsession
```
Something wrong with wayland?
