From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add the browser `next`
Date: Fri, 20 Sep 2019 09:50:47 +0000
Message-ID: <68453.c533488397@nixpkgs.nixlore.dev>
In-Reply-To: <68453@nixpkgs.nixlore.dev>
References: <68453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68453#issuecomment-533488397
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built it in a no-DE StumpWM setup, wrapped it into a DBus session, seems to work from the first glance.

```
env -i DISPLAY=$DISPLAY $(nix-build /home/repos/nixpkgs-test -A nix)/bin/nix run -f /home/repos/nixpkgs-test procps next dbus -c dbus-launch next
```
