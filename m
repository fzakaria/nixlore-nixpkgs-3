From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autoupgrade allows to specify only dates (startAt)
Date: Mon, 30 Dec 2019 13:19:14 +0000
Message-ID: <75861.c569676553@nixpkgs.nixlore.dev>
In-Reply-To: <75861@nixpkgs.nixlore.dev>
References: <75861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75861#issuecomment-569676553
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tex would a `Persistent=` flag not still be nicer, simpy to avoid wasting away valuable processor time throughout the day? I'd much rather have my laptop update when I'm probably not actively using it for anything, or catching up when I turn it back on.

```
system.autoUpgrade = {
    enable = true;
    persistent = true;
};
```

would be very nice.
