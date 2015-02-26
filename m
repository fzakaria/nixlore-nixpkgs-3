From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: backintime: can't choose udev schedule
Date: Thu, 26 Feb 2015 16:46:10 +0000
Message-ID: <6572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6572
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to choose the schedule option 'when drive get connected (udev)' backintime is trying to create udev rules under /etc:

```
Automatic backup: When drive get connected (udev)
cp: cannot create regular file ‘/etc/udev/rules.d/99-backintime-root.rules’: Read-only file system
Command "cp "/tmp/tmp4lwwhqcc" "/etc/udev/rules.d/99-backintime-root.rules"" returns 256
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6572
