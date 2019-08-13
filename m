From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maestral: init at 0.2.6
Date: Tue, 13 Aug 2019 08:25:14 +0000
Message-ID: <66420.c520739614@nixpkgs.nixlore.dev>
In-Reply-To: <66420@nixpkgs.nixlore.dev>
References: <66420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66420#issuecomment-520739614
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's weird. If I do this, everything works:

```sh
nix-build -A maestral -A maestral-gui $(pwd) && result-2/bin/maestral-gui
```
