From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] mopidy-gmusic: init at 1.0.0
Date: Sat, 05 Dec 2015 03:06:38 +0000
Message-ID: <11477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11477
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should work in theory, but it seems like mopidy extensions in general aren't working (tested on unstable):
```
mopidy[2776]: INFO     Disabled extension gmusic: Dependency The 'gmusicapi>=6.0' distribution was not found and is required by the application not found
mopidy[2776]: INFO     Disabled extension spotify: Dependency The 'pyspotify<1.999,>=1.9' distribution was not found and is required by the application not found
```
Can anyone look into this? I don't really know where to start.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11477
base-commit: 1ae8f0f0f73879da27b4440371383a9376a2932a
