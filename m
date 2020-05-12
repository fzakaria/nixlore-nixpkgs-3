From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `networking.domain` is ignored
Date: Tue, 12 May 2020 13:25:07 +0000
Message-ID: <87633.c627343253@nixpkgs.nixlore.dev>
In-Reply-To: <87633@nixpkgs.nixlore.dev>
References: <87633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87633#issuecomment-627343253
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I have `networking.domain` set and it seems to work fine for me:

```
emily@renko ~> hostname --fqdn
renko.emily.moe
emily@renko ~> cat /etc/hostname
renko
```

So there might be some additional configuration details making this break.
