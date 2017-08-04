From: "ixxie" <ixxie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Moving from 17.03 to unstable broke gnome-tweak-tool
Date: Fri, 04 Aug 2017 07:06:33 +0000
Message-ID: <27926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27926
X-GitHub-Login: ixxie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just switched from 17.03 to unstable, and found my gnome-tweak-tool settings didn't carry over. Moreover, while the tweak tool launches fine, and I can see my old settings, they aren't propagated into the system: I see the defaults instead. 


## Technical details

* System: NixOS 17.09pre111447.a7c8f5e419 (Hummingbird)
* Nix version: 1.11.13
* Nixpkgs version: 17.09pre111447.a7c8f5e419
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27926
