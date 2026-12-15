From: "aaravrav" <aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brokkr-flash: init at 2.5.0
Date: Tue, 15 Dec 2026 18:55:39 +0000
Message-ID: <557450.rc4935007978@nixpkgs.nixlore.dev>
In-Reply-To: <557450.patch.b6f8da6d0d39@nixpkgs.nixlore.dev>
References: <557450@nixpkgs.nixlore.dev> <557450.patch.b6f8da6d0d39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557450#discussion_r4935007978
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215185539.bj8HOleeLh-i7i0j1QTqOhW7qtPWJ0EkbhRNwsbXDJ0@z>

> diff --git a/pkgs/by-name/br/brokkr-flash/package.nix b/pkgs/by-name/br/brokkr-flash/package.nix

```suggestion
    (lib.cmakeFeature "FETCHCONTENT_TRY_FIND_PACKAGE_MODE" "ALWAYS")
```
