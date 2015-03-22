From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] profile-cleaner: Add package
Date: Sun, 22 Mar 2015 15:12:18 +0000
Message-ID: <6933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6933
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds `profile-cleaner`.

Use profile-cleaner to reduce the size of browser profiles by organizing
their sqlite databases using sqlite3's vacuum and reindex functions. The
term "browser" is used loosely since profile-cleaner happily works on
some email clients and newsreaders too.

Supported browsers include:
- Aurora
- Chromium (stable, beta, and dev)
- Conkeror
- Firefox (stable, beta, and aurora)
- Google-chrome (stable, beta, and dev)
- Heftig's version of Aurora
- Icedove
- Midori
- Newsbeuter
- Palemoon
- Qupzilla
- Seamonkey
- Thunderbird
- Tor-browser

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6933
base-commit: 2d6566bb85d194cdf597996625102b393eb6c73b
