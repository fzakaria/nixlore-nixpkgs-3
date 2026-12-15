From: "aaravrav" <aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brokkr-flash: init at 2.5.0
Date: Tue, 15 Dec 2026 19:10:23 +0000
Message-ID: <557450.rc4935212459@nixpkgs.nixlore.dev>
In-Reply-To: <557450.rc4935081807@nixpkgs.nixlore.dev>
References: <557450@nixpkgs.nixlore.dev> <557450.rc4935081807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557450#discussion_r4935212459
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brokkr-flash/package.nix b/pkgs/by-name/br/brokkr-flash/package.nix

Removes/replaces
```
    # Remove install script generation:
    # This is needed to fix installPhase
    # The scripts are not needed when using nix anyway
```
