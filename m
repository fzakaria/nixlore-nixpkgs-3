From: "paulvictor" <paulvictor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: APL keyboard layout not accessible
Date: Thu, 16 Apr 2020 18:00:06 +0000
Message-ID: <82763.c614806266@nixpkgs.nixlore.dev>
In-Reply-To: <82763@nixpkgs.nixlore.dev>
References: <82763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82763#issuecomment-614806266
X-GitHub-Login: paulvictor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also facing the same issue. A couple of findings, setting the variant as `common` allows xkbvalidate to accept the config. Another observation is running a `tail -f /var/log/X.0.log` shows a line
```
Error loading keymap /tmp/server-0.xkm
```
every time `setxkbmap apl` is run. Any pointers from here?
