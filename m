From: "nathan-gs" <nathan-gs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SSMTP (networking.defaultMailServer) does not supply "/var/setuid-wrappers/sendmail"
Date: Wed, 09 Sep 2015 20:31:32 +0000
Message-ID: <9759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9759
X-GitHub-Login: nathan-gs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The networking.defaultMailServer module does not publish a sendmail under the expected location of `/var/setuid-wrappers/sendmail`, which breaks several packages.

There is however a link at `/run/current-system/sw/bin/sendmail`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9759
