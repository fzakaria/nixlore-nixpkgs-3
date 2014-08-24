From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Lens 4 4 update
Date: Sun, 24 Aug 2014 09:49:00 +0000
Message-ID: <3718.c53186078@nixpkgs.nixlore.dev>
In-Reply-To: <3718@nixpkgs.nixlore.dev>
References: <3718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3718#issuecomment-53186078
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current state of affairs is here: http://hydra.cryp.to/eval/9086#tabs-still-fail.

It would be great if packages that cannot be fixed right now would be marked as "broken" by adding those lines to the meta section:

```
hydraPlatforms = self.stdenv.lib.platforms.none;
broken = true;
```
