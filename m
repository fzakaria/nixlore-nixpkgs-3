From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Virtualbox USB support.
Date: Tue, 09 Apr 2013 08:04:53 +0000
Message-ID: <457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Virtualbox doesn't appear to be using the new `sysfs` based USB support, and still attempting to use the old `/proc/bus/usb` `usbfs`, which disappeared in kernel `3.2`. 

Maybe /sys needs to be available during compile? I'll see if that helps..

---
GitHub: https://github.com/NixOS/nixpkgs/issues/457
