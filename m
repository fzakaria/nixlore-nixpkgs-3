From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos 16.03 regression - "Page not found" in browsers when `networking.useNetworkd` active
Date: Sun, 22 May 2016 17:36:33 +0000
Message-ID: <14861.c220845208@nixpkgs.nixlore.dev>
In-Reply-To: <14861@nixpkgs.nixlore.dev>
References: <14861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14861#issuecomment-220845208
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regressions are annoying. But at least the manual warns about using `networking.useNetworkd = true`:

```
  Note that this option is experimental, enable at your own risk.
```
