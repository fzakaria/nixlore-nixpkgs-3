From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: profile-sync-daemon: New version available and useOverlayFS?
Date: Thu, 26 Feb 2015 19:13:37 +0000
Message-ID: <6576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6576
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hereby pinging @prikhi,

While searching for my original issue (which was finding the `clean` option for `psd`; which was implemented in a later version than we are shipping) I stumbled upon the following:

I've noticed that there is an oddity with the github page for profile-sync-daemon. Specifically the [README.md](https://github.com/graysky2/profile-sync-daemon/blob/master/README.md) mentions that we supposedly have `useOverlayFS = true/false`, however, I was not able to find that to be the case.

Also, it seems that the author has implemented some NixOS specific modifications in the meantime.

Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6576
