From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature Request: define firefox settings from about:config declaratively
Date: Sat, 17 Dec 2016 20:04:22 +0000
Message-ID: <21244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21244
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello.

[Firefox](https://github.com/NixOS/nixpkgs/blob/81428dd022c26764e9066d381ece90b1e88bd0d2/pkgs/applications/networking/browsers/firefox/wrapper.nix) provides a way of customizing it further than the settings page in the gui: When you type [about:config](http://kb.mozillazine.org/Firefox_:_FAQs_:_About:config_Entries) ([second link](http://kb.mozillazine.org/About:config)) into your browser, you can view lots of its settings - which i would love to describe declaratively via `configuration.nix`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21244
