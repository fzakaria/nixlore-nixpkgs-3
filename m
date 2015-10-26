From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] audio-recorder: init at 1.7-5
Date: Mon, 26 Oct 2015 19:18:15 +0000
Message-ID: <10633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10633
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only issue with this package is that under Gnome 3, without installing any different icon themes but the standard, the icons will be missing. I also had some icons missing under the Arch Linux (AUR) build, so I assume they are rare icons, not provided by most icon themes.

It requires libdbusmenu-gtk3 and libappindicator-gtk3 added by my other pull request #10629.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10633
base-commit: 7270bd05c0129d21fb3227b57904a57e57f0e05e
