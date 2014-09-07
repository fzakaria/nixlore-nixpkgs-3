From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VirtualBox-GuestAdditions-4.3.12-3.16 fails compilation
Date: Sun, 07 Sep 2014 17:31:41 +0000
Message-ID: <4000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4000
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebuilding my system with
   services.virtualbox.enable = true
on my system fails with an error generic_fie_aio_read and generic_file_aio_write undefined.

According to [an Ubuntu bug report](https://bugs.launchpad.net/ubuntu/+source/virtualbox/+bug/1340923) this has been fixed upstream with version 4.3.14.

/cc @svanderburg

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4000
