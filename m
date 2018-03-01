From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: Add Darwin support
Date: Thu, 01 Mar 2018 14:10:43 +0000
Message-ID: <36162.c369602941@nixpkgs.nixlore.dev>
In-Reply-To: <36162@nixpkgs.nixlore.dev>
References: <36162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36162#issuecomment-369602941
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36162&attempt_id=8d5ea4c2-fcaf-4fd1-a824-1d33f85cc421)

Partial log (click to expand)
```
/nix/store/jmsbd19ncx3i5sdbkc9bwd2m8z2aijv0-wireshark-qt-2.4.4/Applications/Wireshark.app/Contents/Frameworks/libwireshark.10.1.4.dylib: fixing dylib
/nix/store/jmsbd19ncx3i5sdbkc9bwd2m8z2aijv0-wireshark-qt-2.4.4/Applications/Wireshark.app/Contents/Frameworks/libwiretap.7.0.4.dylib: fixing dylib
/nix/store/jmsbd19ncx3i5sdbkc9bwd2m8z2aijv0-wireshark-qt-2.4.4/Applications/Wireshark.app/Contents/Frameworks/libwscodecs.1.1.0.dylib: fixing dylib
/nix/store/jmsbd19ncx3i5sdbkc9bwd2m8z2aijv0-wireshark-qt-2.4.4/Applications/Wireshark.app/Contents/Frameworks/libwsutil.8.0.0.dylib: fixing dylib
/nix/store/jmsbd19ncx3i5sdbkc9bwd2m8z2aijv0-wireshark-qt-2.4.4/lib/libwireshark.10.1.4.dylib: fixing dylib
/nix/store/jmsbd19ncx3i5sdbkc9bwd2m8z2aijv0-wireshark-qt-2.4.4/lib/libwiretap.7.0.4.dylib: fixing dylib
/nix/store/jmsbd19ncx3i5sdbkc9bwd2m8z2aijv0-wireshark-qt-2.4.4/lib/libwscodecs.1.1.0.dylib: fixing dylib
/nix/store/jmsbd19ncx3i5sdbkc9bwd2m8z2aijv0-wireshark-qt-2.4.4/lib/libwsutil.8.0.0.dylib: fixing dylib
postPatchMkspecs
/nix/store/jmsbd19ncx3i5sdbkc9bwd2m8z2aijv0-wireshark-qt-2.4.4
```
