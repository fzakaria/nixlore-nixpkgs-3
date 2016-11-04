From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] add defaultConfig for mysql ruby gem
Date: Fri, 04 Nov 2016 00:20:22 +0000
Message-ID: <20140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20140
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The mysql gem doesn't build by default because it has dependencies on system libraries. This lets it build. The mysql gem needs the same libraries as the mysql2 gem.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20140
base-commit: 5ee9bab301d4f01366577d081cf1e332dba65ba6
