From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/tests/plasma5: cannot match username due to sddm changes
Date: Thu, 21 Jun 2018 01:04:11 +0000
Message-ID: <42315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42315
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recent changes to sddm theming in plasma5 make detecting the username nonfunctional, despite being more visually appealing.
Any reasonable way to improve contrast would hopefully make the detection work.
@samueldr suggested perhaps using a different sddm theme with better contrast.
And perhaps the blur could be interfering also.

Here is sddm before the 5.13 release:
![sddm-before](https://hydra.nixos.org/build/75776249/download/1/sddm.png)

Here is after:
![screenshot_20180620_202409](https://user-images.githubusercontent.com/28888242/41691715-046b03a0-74ca-11e8-8aba-db5f1feafc06.png)

cc @fpletz @globin @bkchr @ttuegel 

Also thanks to @grahamc for IRC hand holding.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42315
