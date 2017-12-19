From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Notifications not shown by default when using XFCE4
Date: Tue, 19 Dec 2017 12:08:21 +0000
Message-ID: <21266.c352731301@nixpkgs.nixlore.dev>
In-Reply-To: <21266@nixpkgs.nixlore.dev>
References: <21266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21266#issuecomment-352731301
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have been fixed:

```
nix-shell -p libnotify --run 'notify-send It works!'
```
