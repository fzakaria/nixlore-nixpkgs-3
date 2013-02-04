From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xfce refactoring and update
Date: Mon, 04 Feb 2013 19:44:47 +0000
Message-ID: <296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,
for a long time I've been trying updates to some Xfce packages. Now I cleaned up the expressions, so they might be merged. It's an almost complete rewrite, so diffs won't be probably much helpful.

The resulting diff: https://github.com/vcunat/nixpkgs/tree/vlada/xfce-notg
Many commits via TopGit: https://github.com/vcunat/nixpkgs/tree/vlada/xfce (unfortunately GitHub can't display properly but hopefully you can checkout and use "tg log")

To use on login you also need this minor nixos patch https://github.com/vcunat/nixos/commit/580c0ccbf7b3c9aabbd89c286ac8071d2eef10fc

**Testing**: I've been using some of the packages for many months. Now I briefly tried 4.10 on a clean $HOME and the only issue I found was that most icons aren't  displayed until one chooses an icon theme. I don't know yet where the problem is and I expect to have little time this week for such things.

Also I plan to look into showing unmounted mountable media in Thunar.

Any comments welcome.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296
