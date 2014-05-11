From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failed to reset devices.list on /system.slice: Invalid argument
Date: Sun, 11 May 2014 10:56:36 +0000
Message-ID: <2612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2612
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the journal logs:

```
systemd[1]: Failed to reset devices.list on /system.slice: Invalid argument
cron[1721]: (*system*) RELOAD (/etc/crontab)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2612
