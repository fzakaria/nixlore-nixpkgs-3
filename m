From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picplanner: init at 0.5.4
Date: Sun, 08 Feb 2026 00:55:03 +0000
Message-ID: <488058.rc2778311531@nixpkgs.nixlore.dev>
In-Reply-To: <488058.patch.5521abebfa50@nixpkgs.nixlore.dev>
References: <488058@nixpkgs.nixlore.dev> <488058.patch.5521abebfa50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488058#discussion_r2778311531
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260208005503.Znj03F8d-CyM8Qie8Z72GHAoafT10TywOD2unowvieo@z>

> diff --git a/pkgs/by-name/pi/picplanner/package.nix b/pkgs/by-name/pi/picplanner/package.nix

```suggestion
    tag = "v${finalAttrs.version}";
```
