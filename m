From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_Deadbeef_0.7.2_=E2=86=92_1.8.0?=
Date: Sat, 13 Apr 2019 09:33:54 +0000
Message-ID: <59187.c482793632@nixpkgs.nixlore.dev>
In-Reply-To: <59187@nixpkgs.nixlore.dev>
References: <59187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59187#issuecomment-482793632
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also failed in the previous version, but it never showed a dialog box for this:

```
dlopen error: /nix/store/nxp9nlqs9d0x79yx3s08n87z61jxdgsx-deadbeef-0.7.2/lib/deadbeef/wildmidi.so: undefined symbol: X
trying /nix/store/nxp9nlqs9d0x79yx3s08n87z61jxdgsx-deadbeef-0.7.2/lib/deadbeef/wildmidi.fallback.so...
plugin not found or failed to load
```
