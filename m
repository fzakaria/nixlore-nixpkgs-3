From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Boot problems for channel 14.12
Date: Mon, 17 Aug 2015 23:49:36 +0000
Message-ID: <9310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9310
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello community,

I ran into some serious problems today that took my many hours to trace and fix.

I changed from the unstable channel to channel 14.12, because I ran into some trouble with some applications (redmine for example). Well after changing it on my server it worked like a charm. So I tried on my laptop. During build my machine freezed. After that It did not boot into Grub. It only showed the Lenovo logo. So I booted into a USB with NixOS 15.06. I changed the channels again from unstable to 14.12, tried a new config and rebooted. No change. After a while I gave up and formated the disk. I repeated, no change. Lastly I did not change to 14.12 and did nix-install.... and its boots again.

So maybe downgrading like this is not intended (even if it worked on my fresh server) or this is some other problem.

I have a Lenovo Y510p, 500g ssd, 1tb hdd, 16g ram.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9310
