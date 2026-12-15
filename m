From: "aaravrav" <aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brokkr-flash: init at 2.5.0
Date: Tue, 15 Dec 2026 19:09:37 +0000
Message-ID: <557450.rc4935201925@nixpkgs.nixlore.dev>
In-Reply-To: <557450.rc4935007978@nixpkgs.nixlore.dev>
References: <557450@nixpkgs.nixlore.dev> <557450.rc4935007978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557450#discussion_r4935201925
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215190937.LzaRDCSTxAzsDZutycbN9Tpsuzs2bztgWyAlEgDQzFA@z>

> diff --git a/pkgs/by-name/br/brokkr-flash/package.nix b/pkgs/by-name/br/brokkr-flash/package.nix

For me the all the deletion previews are showing up as blank

This one removes
```nix
    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_SPDLOG" "${spdlog.src}")
    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_FMT" "${fmt_11.src}")
```
