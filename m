From: "humanitiesNerd" <humanitiesNerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [documentation] misleading section in the manual
Date: Thu, 22 May 2014 00:50:10 +0000
Message-ID: <2715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2715
X-GitHub-Login: humanitiesNerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This section in the manual 
http://nixos.org/nix/manual/#idm47361539520832

is misleading in that the download link instructs us to use the nx-channel

I tried myself and the line

$ nix-env -qaf nixpkgs-version '*'

doesn't work, while

$ nix-env -qa '*'

does

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2715
