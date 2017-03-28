From: "jpierre03" <jpierre03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] textadept: bombay update without version pinning
Date: Tue, 28 Mar 2017 21:31:09 +0000
Message-ID: <24423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24423
X-GitHub-Login: jpierre03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Can't build on [hydra](http://hydra.hydra.prunetwork.fr/build/59378/nixlog/3) due to mercurial repo update since last package update. https://foicica.com/hg/bombay
On official hydra it works https://hydra.nixos.org/job/nixpkgs/trunk/textadept.x86_64-linux

~~~
trying http://foicica.com/hg/bombay/archive/tip.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0

100  2211    0  2211    0     0   2492      0 --:--:-- --:--:-- --:--:--  2492
unpacking source archive /tmp/nix-build-tip.zip.drv-0/tip.zip
output path ‘/nix/store/l8rk7lv1damykjnl463kmx1fdz1sxh4q-tip.zip’ has r:sha256 hash ‘0illabngrrxidkprgz268wgjqknrds34nhm6hav95xc1nmsdr6jj’ when ‘05fnh1imxdb4sb076fzqywqszp31whdbkzmpkqxc8q2r1m5vj3hg’ was expected
~~~

###### Things done

- copy-pasted suggested sha256 from hydra

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24423
base-commit: 7ebc75a9a65b7e389a1b9467ede620de887ee4b7
