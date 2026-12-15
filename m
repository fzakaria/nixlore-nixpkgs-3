From: "aaravrav" <aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brokkr-flash: init at 2.5.0
Date: Tue, 15 Dec 2026 18:58:08 +0000
Message-ID: <557450.rc4935042059@nixpkgs.nixlore.dev>
In-Reply-To: <557450.patch.5cafec6ccf15@nixpkgs.nixlore.dev>
References: <557450@nixpkgs.nixlore.dev> <557450.patch.5cafec6ccf15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557450#discussion_r4935042059
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215185808.CmZ5-8MbdTOPKlJrv0JX5WQ0TJ0p13E6x11g-o6MtEU@z>

> diff --git a/pkgs/by-name/br/brokkr-flash/package.nix b/pkgs/by-name/br/brokkr-flash/package.nix

```suggestion
    maintainers = with lib.maintainers; [ ungeskriptet ];
    platforms = lib.platforms.linux;
```
From my limited testing this doesn't work on darwin
