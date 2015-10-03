From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virtualbox: Does not work since I'm on kernel 4.*, worked with 3.18.*
Date: Sat, 03 Oct 2015 11:26:58 +0000
Message-ID: <10203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10203
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I always have to boot into older generations (with kerne 3.18.*) to use virtualbox, which is really annoying me right now.

Since I updated to 4.1._, vbox is not working anymore and I couldn't test 4.0._ due to build failure for my ati_unfree driver.

Can someone please investigate?

The error is that virtualbox cannot access the kernel driver. When trying `modprobe vboxdrv` it tells me `modprobe: FATAL: Module vboxdrv not found.`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10203
