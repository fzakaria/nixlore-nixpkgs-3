From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rsnapshot fails due to no permission to write /var/log/rsnapshot
Date: Tue, 10 Feb 2015 19:03:03 +0000
Message-ID: <6289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6289
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is simalar to #6277.

`rsnapshot -v -c /nix/store/<hash>-gen-rsnapshot.conf hourly` fails with:
```
Could not open logfile /var/log/rsnapshot for writing
Do you have write permission for this file?
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6289
