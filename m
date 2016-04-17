From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Secure NFS configuration
Date: Sun, 17 Apr 2016 20:19:18 +0000
Message-ID: <14785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14785
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to secure NFS configuration files like `/etc/hosts.{deny,allow}` would have to be filled with correct configuration data. The current NFS NixOS module does not allow one to configure these, so how is one supposed to deploy NFS on NixOS? 

One could argue that it is not responsible to even give the suggestion that NFS is supported in any fashion on NixOS today. 

See https://help.ubuntu.com/community/SettingUpNFSHowTo for documentation for Ubuntu NFS setup.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14785
