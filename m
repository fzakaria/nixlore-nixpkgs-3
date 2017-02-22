From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Booting new installation fails
Date: Wed, 22 Feb 2017 09:47:19 +0000
Message-ID: <23050.c281620083@nixpkgs.nixlore.dev>
In-Reply-To: <23050@nixpkgs.nixlore.dev>
References: <23050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23050#issuecomment-281620083
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When booting into generation 3 (11 does not boot to a login prompt, as the image above shows), I see the following: A disk cannot be mounted by UUID (this is because generation 3 is _before_ I moved to use `/dev/sda1` and so on).

It also tells me:

```
systemd[743]: emergency.service: Failed at step EXEC spawning /run/current-system/sw/bin/plymouth: No such file or directory
```

(I typed the above by hand from the screen, typos may be there)

I don't know why generation 11 fails...
