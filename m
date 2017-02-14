From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Monitor EBS volumes being resized and resize filesystem and partition automatically
Date: Tue, 14 Feb 2017 18:31:07 +0000
Message-ID: <22800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22800
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of yesterday, AWS now supports EBS volume resizing. A while back, @edolstra added support for resizing the filesystem on boot of our EC2 instances, but it would be cool if we supported the resize live. I don't know how to monitor the underlying resize event though. Once we can catch it, it seems fairly easy to apply the same logic that he added at boot time.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22800
