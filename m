From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Backport Plasma 5.8
Date: Tue, 08 Nov 2016 08:04:14 +0000
Message-ID: <20197.c259070952@nixpkgs.nixlore.dev>
In-Reply-To: <20197@nixpkgs.nixlore.dev>
References: <20197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20197#issuecomment-259070952
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The network manager widget does not work. I see two different error messages:

```
Fout bij het laden van QML-bestand: file:///nix/store/xhpanjz21ycxqkj9w7cr85rvmqdgihk2-plasma-nm-5.8.3/share/plasma/plasmoids/org.kde.plasma.networkmanagement/contents/ui/main.qml:37:34: Type PopupDialog unavailable
```

```
Fout bij het laden van QML-bestand: file:///nix/store/xhpanjz21ycxqkj9w7cr85rvmqdgihk2-plasma-nm-5.8.3/share/plasma/plasmoids/org.kde.plasma.networkmanagement/contents/ui/main.qml:37:34: Type PopupDialog unavailable
file:///nix/store/xhpanjz21ycxqkj9w7cr85rvmqdgihk2-plasma-nm-5.8.3/share/plasma/plasmoids/org.kde.plasma.networkmanagement/contents/ui/PopupDialog.qml:74:23: Type ConnectionItem unavailable
file:///nix/store/xhpanjz21ycxqkj9w7cr85rvmqdgihk2-plasma-nm-5.8.3/share/plasma/plasmoids/org.kde.plasma.networkmanagement/contents/ui/ConnectionItem.qml:389:17: Cannot assign to non-existent property "revealPasswordButtonShown"
```
