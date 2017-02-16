From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: i3lock/xlockmore can no longer verify my password through PAM
Date: Thu, 16 Feb 2017 12:13:34 +0000
Message-ID: <22862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22862
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been running `i3lock` on NixOS successfully for quite a while, but two days ago it stopped working properly. It still locks the screen, alright, but I can no longer unlock it. No matter how often I enter my password, all I get is:

~~~
i3lock[6929]: pam_unix(i3lock:auth): authentication failure; logname= uid=1000 euid=1000 tty=:0.0 ruser= rhost=  user=simons
~~~

in systemd's journal. I have updated to the latest `nixos-unstable` at 17.03pre100896 (4450327), but the problem persists.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22862
