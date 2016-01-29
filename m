From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kde5 bluedevil plasmoid : enable bluez5 bluetooth functionality
Date: Fri, 29 Jan 2016 22:10:08 +0000
Message-ID: <12683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12683
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
- Fixed a bug in bluedevil (link to a .js file)
- Made bluez5 the default bluetooth service except for kde4
- created org.bluez.obex systemd dbus service
- Patched bluez5 using bluez-5.37-obexd_without_systemd-1.patch
in order to enable obex when using either the bluedevil plasmoid
or dolpin file manager within plasma workspaces 5.

The functionality was tested using a Sony Xperia Z, the machine
and the handset paired  and two different files were sent in both
directions successfully.
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12683
base-commit: 4c8aab914091217962b28617ec172e7ae29705c8
