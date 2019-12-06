From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: joplin-desktop: can't start from gnome menu
Date: Fri, 06 Dec 2019 20:04:03 +0000
Message-ID: <73981.c562718494@nixpkgs.nixlore.dev>
In-Reply-To: <73981@nixpkgs.nixlore.dev>
References: <73981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73981#issuecomment-562718494
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From AppRun:
```
# exit immediately if $DESKTOPINTEGRATION is not empty
if [ ! -z "$DESKTOPINTEGRATION" ] ; then
  exit 0
fi
```

This would stop AppImage from creating the wrong desktop icon
