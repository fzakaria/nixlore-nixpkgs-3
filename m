From: "fubarbaz" <fubarbaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dynamic wireless configuration for NixOS
Date: Mon, 28 Nov 2016 09:44:13 +0000
Message-ID: <20765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20765
X-GitHub-Login: fubarbaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have multiple wireless networks defined. Some of those are not connected to the Internet. NixOS will just select one and keep it, even it is can't e.g. `ping 8.8.8.8`. I would like it to automatically connect to all configured interfaces, but only keep those which can execute some test script (and the default for that should be `ping 8.8.8.8` (or another high quality service provider)). Currently, I had to even reboot my machine in order to connect to a newly attached device and comment the other configured wifi access points, which is obviously sub-optimal.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20765
