From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xfce: use sessionPackages
Date: Thu, 06 Feb 2020 12:50:32 +0000
Message-ID: <78421.c582891431@nixpkgs.nixlore.dev>
In-Reply-To: <78421@nixpkgs.nixlore.dev>
References: <78421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78421#issuecomment-582891431
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From IRC with @jtojnar 
```
worldofpeace https://github.com/NixOS/nixpkgs/pull/78421 should probably be mentioned in release notes as it disallows using Xfce as a DE with a different WM

worldofpeace: We use it as such in the example `defaultSession = "xfce+icewm";` in the release highlights 🤣️

Jan Tojnar: oh no, that's actually no good. I know a lot of people in NixOS use xfce with a different wm and they totally wouldn't be happy with that
```

Ideally the `Xfce` session would  use `sessionPackages` and users can still construct `+` `wm` sessions.
@jtojnar can we even do that? If not, I guess we can revert this on master and release.
