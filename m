From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build GNOME Terminal with GNOME Shell search provider
Date: Mon, 04 Jan 2016 14:50:17 +0000
Message-ID: <12135.c168696509@nixpkgs.nixlore.dev>
In-Reply-To: <12135@nixpkgs.nixlore.dev>
References: <12135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12135#issuecomment-168696509
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it's looking into the wrong directory, `org.gnome.ShellSearchProvider2.xml` is here:

```
/nix/store/6j2s8zs5kpmlvgmlc3j1mk3wqikd6phv-gnome-shell-3.16.1/share/dbus-1/interfaces/org.gnome.ShellSearchProvider2.xml
```
