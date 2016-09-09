From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixpkgs no longer works on Mac OS <=10.9
Date: Fri, 09 Sep 2016 19:47:48 +0000
Message-ID: <18472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18472
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I broke our main compatibility layer in https://github.com/NixOS/nixpkgs/commit/948b7f23bbc42a87e66a473c5c4543cfa5a03da7, since I don't really feel like supporting it and didn't think the effort was worth it for how few Mac users keep their machines on older systems.

Looking for feedback from people who think this is a bad idea and want support for old Darwin versions. It might be possible to revive the old approach, or by inserting other compatibility shims to approximate the syscall variations between kernels.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18472
