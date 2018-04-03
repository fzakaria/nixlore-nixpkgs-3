From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gvfs build fails non-deterministcally on unstable
Date: Tue, 03 Apr 2018 10:52:27 +0000
Message-ID: <38378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38378
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream bug: https://bugzilla.gnome.org/show_bug.cgi?id=794549

Random hydra log: https://hydra.nixos.org/build/72338243/nixlog/1

We should probably switch back to autotools as suggested until it's fixed upstream? Or would turning parallel building off fix it too?

cc @jtojnar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38378
