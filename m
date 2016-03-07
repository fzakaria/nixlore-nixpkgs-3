From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kde5.dolphin: QPixmap problem
Date: Mon, 07 Mar 2016 13:30:59 +0000
Message-ID: <11556.c193248892@nixpkgs.nixlore.dev>
In-Reply-To: <11556@nixpkgs.nixlore.dev>
References: <11556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11556#issuecomment-193248892
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can set this in `configuration.nix` like so:

```
environment.variables = { XDG_CURRENT_DESKTOP = "kde"; };
```

Was the variable simply unset before, or are you using another desktop?
