From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dropbox has no icon in KDE 5 since multiple-outputs merge
Date: Mon, 02 May 2016 19:21:01 +0000
Message-ID: <15171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15171
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The command

```
$(nix-build -A dropbox)/bin/dropbox
```

should start the Dropbox daemon, but nothing happens. It works in NixOS 16.03, but it stopped working after multiple-outputs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15171
