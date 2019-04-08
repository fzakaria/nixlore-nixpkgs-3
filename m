From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_Deadbeef_0.7.2_=E2=86=92_1.8.0?=
Date: Mon, 08 Apr 2019 19:41:38 +0000
Message-ID: <59187.c480977993@nixpkgs.nixlore.dev>
In-Reply-To: <59187@nixpkgs.nixlore.dev>
References: <59187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59187#issuecomment-480977993
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the moment wildmidi plug-in is broken:

```
dlopen error: /nix/store/ad41yrj56xm27mzhzlkgmxks1z2g3y7s-deadbeef-with-plugins-1.8.0/lib/deadbeef/wildmidi.so: undefined symbol: X
trying /nix/store/ad41yrj56xm27mzhzlkgmxks1z2g3y7s-deadbeef-with-plugins-1.8.0/lib/deadbeef/wildmidi.fallback.so...
plugin wildmidi.so not found or failed to load
```
