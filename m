From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openssh_with_kerberos broken since 7.1p2 update
Date: Fri, 19 Feb 2016 22:58:33 +0000
Message-ID: <13140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13140
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http://hydra.nixos.org/job/nixpkgs/trunk/openssh_with_kerberos.x86_64-linux
http://hydra.nixos.org/job/nixpkgs/trunk/openssh_with_kerberos.x86_64-darwin

Broken since a7f09e97734792b7d3d68b13825ced07f737a006
Just need to update the gssapi patch to match the openssh version.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13140
