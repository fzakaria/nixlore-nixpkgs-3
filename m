From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] byobu 5.37 integration
Date: Mon, 06 May 2013 11:10:52 +0000
Message-ID: <506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added byobu (a screen replacemnt) which i find better than tmux as i can now type:
    byobu
    du -a /
    (hit ctrl+c) after a while
    and then i can use the konsole or shift+pgup to scrollback

in screen i had to use the ctrl+a pgup and to select text spanning more than 25 lines of the screen teriminal was usually a pain.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/506
base-commit: d0a58b35363c03e13f724eca6c1105995fa2090b
