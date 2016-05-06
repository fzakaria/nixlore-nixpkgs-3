From: "thall" <thall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi: 0.15.12 -> 1.0.0
Date: Fri, 06 May 2016 07:37:39 +0000
Message-ID: <14950.c217371318@nixpkgs.nixlore.dev>
In-Reply-To: <14950@nixpkgs.nixlore.dev>
References: <14950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14950#issuecomment-217371318
X-GitHub-Login: thall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Im getting an error since this patch.

```
[~]$ rofi -show run
xkbcommon: ERROR: couldn't find a Compose file for locale "en_US.UTF-8"
Failed to get keyboard compose table. Trying to limp on.
```

Everything seems to work so i dont know the implications of this.
