From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libreoffice starts with warnings
Date: Tue, 01 May 2018 19:35:04 +0000
Message-ID: <39831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39831
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Within a few 100ms, I see the following:
```
LC_ALL=C libreoffice 
mkdir: cannot create directory '/run/user/1000/libreoffice-dbus': File exists
Unknown username "pulse" in message bus configuration file
Failed to drop supplementary groups: Operation not permitted
Failed to start message bus: Failed to set GID to 4: Operation not permitted
```
Expected output when running libreoffice, no warnings.

NixOS 18.03 (release-channel)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39831
