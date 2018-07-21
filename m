From: "clojurians-org" <clojurians-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: how to access vm created by virtualbox-image.nix?
Date: Sat, 21 Jul 2018 11:35:37 +0000
Message-ID: <43884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43884
X-GitHub-Login: clojurians-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i download the image: http://nixos.org/releases/nixos/virtualbox-nixops-images/virtualbox-nixops-18.03pre131587.b6ddb9913f2.vmdk.xz from nixpkgs/nixos/modules/virtualisation/virtualbox-image.nix

but i have no idea how to ssh into it as i don't know the password.

i try to execute the following command, it still ask me the password:

ssh -i /etc/ssh/ssh_host_ed25519_key root@192.168.56.101

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43884
