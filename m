From: "aragnon" <aragnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NFSv4 integrated security
Date: Sun, 20 Mar 2016 21:58:35 +0000
Message-ID: <14091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14091
X-GitHub-Login: aragnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If one looks at `http://nfs.sourceforge.net/nfs-howto/ar01s06.html` and compares that to what NixOS is currently offering, it seems the default setup is rather insecure. I would like to see a module which manages all aspects of NFS configuration (so, including managing /etc/hosts.{allow,deny}, etc).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14091
