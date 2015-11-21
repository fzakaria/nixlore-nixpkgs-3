From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Modemmanager systemd service missing?
Date: Sat, 21 Nov 2015 23:03:24 +0000
Message-ID: <11197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11197
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on 16.03pre71289.7ae05ed, amd64.

I wanted to use 4g modem but have some problems with it. I added modemmanager to system packages in /etc/nixos, the package is installed but looks like service is missing, there is no configuration option to enable it and there is no systemd service despite the fact that service provides systemd service file.

Am I missing something?

Similar problem I have with geoclue2 package, but this is even more fun.
The geoclue2 package provides systemd serivce and provides configuration option: `services.geoclue2.enable`. Despite the fact I enabled it and added manually to system packages as well I don't have geoclue2 service in my system :(

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11197
