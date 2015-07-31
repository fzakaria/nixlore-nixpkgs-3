From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fonts.fonts requires a reboot
Date: Fri, 31 Jul 2015 14:48:02 +0000
Message-ID: <9027.c126713253@nixpkgs.nixlore.dev>
In-Reply-To: <9027@nixpkgs.nixlore.dev>
References: <9027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9027#issuecomment-126713253
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Surely this is only the case for server-side font rendering, which hardly any modern application uses anymore?

Also, `nixos-rebuild` does show a warning:

```
NOT restarting the following changed units: display-manager.service
```

However, it would be good if such changes took effect on X logout/login (rather than requiring a `systemctl restart display-manager`).
