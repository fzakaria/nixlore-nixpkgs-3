From: "saggzz" <paul.bajorat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/21] Update alternative_installation_guide.md
Date: Tue, 31 Dec 2019 13:06:10 +0000
Message-ID: <76734.patch.58ad1af11995@nixpkgs.nixlore.dev>
In-Reply-To: <76734@nixpkgs.nixlore.dev>
References: <76734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76734/commits/58ad1af119956b5763d8e27636e3e42aa6e2d969
X-GitHub-Login: joriatyBen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 alternative_installation_guide.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/alternative_installation_guide.md b/alternative_installation_guide.md
index e4a0ffe41fdf..27d282c6a828 100644
--- a/alternative_installation_guide.md
+++ b/alternative_installation_guide.md
@@ -112,5 +112,7 @@ nmcli device wifi connect "SSID" --ask
 ```
 followed by entering the correct password
 9. Installed git by typeing `nix-env -iA nixos.pkgs.gitAndTools.gitFull`, created ssh key (`ssh-keygen`).
+
 10. Forked the github nixos repo, set the ssh-key and `git clone https://github.com/nixos/nixpkgs ~/nixpkfs`
+
 11. Now i am ready to start with my fresh NixOS. 
