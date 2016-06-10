From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS desktop tests
Date: Fri, 10 Jun 2016 13:47:01 +0000
Message-ID: <16124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16124
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the kde5 test some time ago and since then it's always failing: http://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.sddm-kde5.x86_64-linux

I believe the test machine needs more power to make the test pass the 900s limit. Here I need VM acceleration and the test passes in 1m50.398s.

What can be done about this? Should the time limit be increased or is it possible to make hydra run the test on a more powerful machine?

Another option is to simplify or remove the test but I think the test is good to have if we want to move from kde4 to kde5 in the LiveCD.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16124
