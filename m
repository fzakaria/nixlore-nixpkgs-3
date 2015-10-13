From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't enable copy-com service
Date: Tue, 13 Oct 2015 16:27:55 +0000
Message-ID: <10379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10379
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't enable it with `services.copy-com.enable = true;`. I get `error: The option 'services.copy-com' defined in '/etc/nixos/configuration.nix' does not exist.`
Also `copy-com` is not registered in `module-list.nix`.
I use 15.09.
/cc @nathan-gs @nckx

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10379
