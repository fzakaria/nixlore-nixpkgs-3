From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.openvpn.enable defaults to true
Date: Thu, 10 Sep 2015 02:40:22 +0000
Message-ID: <9764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9764
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I came across [this](http://nixos.org/nixos/manual/ch-options.html#opt-services.openvpn.enable), I did a double-take, because I wasn't expecting it to default to true. The code has a comment saying it's obsolete, but the documentation looks scary.

Any particular reason the option is still around?

It looks like @edolstra changed it in 2012: https://github.com/NixOS/nixpkgs/commit/b2910df04e4ec3e707ad08074bd128dedf9b2c23.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9764
