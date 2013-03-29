From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lightdm: Add lightdm and lightdm-gtk-greeter
Date: Fri, 29 Mar 2013 14:39:21 +0000
Message-ID: <420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the [LightDM](http://launchpad.net/lightdm) display and login manager, along with the [LightDM GTK Greeter](http://launchpad.net/lightdm-gtk-greeter). A few patches are needed to get things running without any manual intervention - which is just the normal fuss about hard-coded directories. I haven't yet submitted these patches upstream, but plan to.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/420
base-commit: 2fa4e36946d5013663c01f8652be7bfc22efe777
