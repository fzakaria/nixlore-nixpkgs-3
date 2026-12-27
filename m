From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] space-grotesk: init at 2.0.0
Date: Sun, 27 Dec 2026 00:00:30 +0000
Message-ID: <382019.rc5063570469@nixpkgs.nixlore.dev>
In-Reply-To: <382019.patch.3be60e7690bd@nixpkgs.nixlore.dev>
References: <382019@nixpkgs.nixlore.dev> <382019.patch.3be60e7690bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382019#discussion_r5063570469
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/space-grotesk/package.nix b/pkgs/by-name/sp/space-grotesk/package.nix

```suggestion
  nativeBuildInputs = [
    installFonts
  ];
```
