From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Disable syncthing's update notification
Date: Tue, 21 Jul 2015 06:13:36 +0000
Message-ID: <8910.c123178557@nixpkgs.nixlore.dev>
In-Reply-To: <8910@nixpkgs.nixlore.dev>
References: <8910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8910#issuecomment-123178557
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. There's also the option to set the environment variable

```
STNOUPGRADE     Disable automatic upgrades.
```

That might be even better.
