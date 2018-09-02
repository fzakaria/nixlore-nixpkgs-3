From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin-gettext-tools: init at 1.0.8
Date: Sun, 02 Sep 2018 03:57:28 +0000
Message-ID: <45926.c417903267@nixpkgs.nixlore.dev>
In-Reply-To: <45926@nixpkgs.nixlore.dev>
References: <45926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45926#issuecomment-417903267
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45926&attempt_id=fbafe3ca-ab94-4cbb-a15b-dc8a0ca3542c)

Attempted: deepin.deepin-gettext-tools

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/ihkjpkxhx9h3ppdg3mix672292qmdg0j-deepin-gettext-tools-1.0.8
/nix/store/ihkjpkxhx9h3ppdg3mix672292qmdg0j-deepin-gettext-tools-1.0.8/lib/deepin-gettext-tools/generate_mo.py: interpreter directive changed from " /usr/bin/env python" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python"
/nix/store/ihkjpkxhx9h3ppdg3mix672292qmdg0j-deepin-gettext-tools-1.0.8/lib/deepin-gettext-tools/update_pot.py: interpreter directive changed from " /usr/bin/env python" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python"
/nix/store/ihkjpkxhx9h3ppdg3mix672292qmdg0j-deepin-gettext-tools-1.0.8/bin/deepin-desktop-ts-convert: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/q9ajsngf2w3r10dg7b1148wzq1avp4gj-perl-5.28.0/bin/perl"
/nix/store/ihkjpkxhx9h3ppdg3mix672292qmdg0j-deepin-gettext-tools-1.0.8/bin/deepin-policy-ts-convert: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/ihkjpkxhx9h3ppdg3mix672292qmdg0j-deepin-gettext-tools-1.0.8...
wrapping `/nix/store/ihkjpkxhx9h3ppdg3mix672292qmdg0j-deepin-gettext-tools-1.0.8/bin/deepin-policy-ts-convert'...
wrapping `/nix/store/ihkjpkxhx9h3ppdg3mix672292qmdg0j-deepin-gettext-tools-1.0.8/lib/deepin-gettext-tools/generate_mo.py'...
wrapping `/nix/store/ihkjpkxhx9h3ppdg3mix672292qmdg0j-deepin-gettext-tools-1.0.8/lib/deepin-gettext-tools/update_pot.py'...
/nix/store/ihkjpkxhx9h3ppdg3mix672292qmdg0j-deepin-gettext-tools-1.0.8
```
