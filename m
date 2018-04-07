From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox package (59.0.2) is missing icon in 18.03
Date: Sat, 07 Apr 2018 00:30:49 +0000
Message-ID: <38536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38536
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Firefox package in 18.03-stable contains no icon and none is displayed.  
This is because `/nix/store/4ps5j72qc21sib7m7h5mmm4zbj5i5q4f-firefox-59.0.2/share/icons/hicolor/128x128/apps/`  contains no files, but should contain `firefox.png` icon, because `/nix/store/4ps5j72qc21sib7m7h5mmm4zbj5i5q4f-firefox-59.0.2/share/applications/firefox.desktop` references `Icon=firefox` .

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38536
