From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gmic_krita_qt: Init at 2.3.6
Date: Fri, 28 Sep 2018 14:09:18 +0000
Message-ID: <47442.c425447608@nixpkgs.nixlore.dev>
In-Reply-To: <47442@nixpkgs.nixlore.dev>
References: <47442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47442#issuecomment-425447608
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also need to be fixed:

```
fixed-output derivation produced path '/nix/store/fzlsair6andvfw8dlydn6yjv33sb8ps9-source' with sha256 hash '1yg9ri3n07drv8gz4x0mn39ryi801ibl26jaza47m19ma893m8fi' instead of the expected hash '0f69r460lyfb021m7bs8s4rxa3png51cbp1izywsy3sprjd1s57p'
```
