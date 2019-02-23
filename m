From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Games don't work on sway-beta
Date: Sat, 23 Feb 2019 07:01:33 +0000
Message-ID: <55932.c466623757@nixpkgs.nixlore.dev>
In-Reply-To: <55932@nixpkgs.nixlore.dev>
References: <55932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55932#issuecomment-466623757
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos Issue fixed after I've added a line describing external monitor configuration:
```
-output eDP-1 pos 1920,0 res 1920x1080 scale 1.5
+output HDMI-A-2 pos 0 0 res 1920x1200
+output eDP1 pos 1920 0 res 1920x1080 scale 1.5
```
