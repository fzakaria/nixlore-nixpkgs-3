From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Calf package does not set `LV2_PATH`
Date: Sun, 26 Aug 2018 22:50:09 +0000
Message-ID: <45663.c416078651@nixpkgs.nixlore.dev>
In-Reply-To: <45663@nixpkgs.nixlore.dev>
References: <45663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45663#issuecomment-416078651
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A setup hook for LV2 plugins would be nice. It would allow us to simplify pulseeffects expression

https://github.com/NixOS/nixpkgs/blob/c2c13157bb4339069874206fa9588e75d106c808/pkgs/applications/audio/pulseeffects/default.nix#L95

to

```nix
  --set LV2_PATH "$LV2_PATH"
```
