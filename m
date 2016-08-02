From: "jdreaver" <jdreaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] NixOS manual: Add docs for Virtualbox guest
Date: Tue, 02 Aug 2016 17:11:29 +0000
Message-ID: <17454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17454
X-GitHub-Login: jdreaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a sub-section to the Installation section that copies the most important material from https://nixos.org/wiki/Installing_NixOS_in_a_VirtualBox_guest. I left out the minimal install section for servers since I think that belongs elsewhere in the manual. I also left out the port forwarding part because, as the UPDATE says, it can be done easily in the virtualbox GUI now.

Let me know if you want me to add the minimal server setup section here, or if you have a suggestion for a better place to put it.

(The issue for this is #13311)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17454
base-commit: f4e1041e318ef83ede7b6162b87191f25f01e534
