From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ffado: should install .ffado/configuration
Date: Mon, 07 Mar 2016 14:09:43 +0000
Message-ID: <13738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13738
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I'd faced the same issue described here:
https://sourceforge.net/p/ffado/mailman/ffado-user/thread/20110205154307.385b9202@stein/

I needed to download and copy the configuration file to the ~/.ffado dir. Could we patch it to point to $out/share/libffado/configuration or something? it's just not obvious
cc: @goibhniu @wkennington

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13738
