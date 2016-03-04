From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromium stable update (48 -> 49)
Date: Fri, 04 Mar 2016 05:47:51 +0000
Message-ID: <13665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13665
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chromium stable has just been released as `49.0.2623.75`, with 26 security fixes: http://googlechromereleases.blogspot.co.at/2016/03/stable-channel-update.html

Sorry to bump this, just as we got `48.0.2564.116`, but as a matter of security, we really need to track chromium stable. I just built it, and it works fine on x86_64. Currently, the updater doesn't see binary plugins, but that might be due to the previous updater from nixos-unstable.

cc @aszlig

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13665
