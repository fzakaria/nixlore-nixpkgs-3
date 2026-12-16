From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beadwork: fix tests on aarch64-linux
Date: Wed, 16 Dec 2026 10:39:09 +0000
Message-ID: <602925.rc4944458636@nixpkgs.nixlore.dev>
In-Reply-To: <602925.patch.c4401c7575e8@nixpkgs.nixlore.dev>
References: <602925@nixpkgs.nixlore.dev> <602925.patch.c4401c7575e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602925#discussion_r4944458636
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216103909.a7IU2aY9EuT5zP9EwvM52OnY7tTZ12C_529LewGug3Q@z>

> diff --git a/pkgs/by-name/be/beadwork/package.nix b/pkgs/by-name/be/beadwork/package.nix

```suggestion
  meta = {
    description = "Git-native work management for AI coding agents";
    homepage = "https://github.com/jallum/beadwork";
    license = lib.licenses.mit;
    mainProgram = "bw";
    maintainers = with lib.maintainers; [ munksgaard ];
    platforms = lib.platforms.linux ++ lib.platforms.darwin;
  };
```
