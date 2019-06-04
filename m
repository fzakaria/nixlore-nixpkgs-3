From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] luarocks-packages.csv: remove unnecessary servers
Date: Tue, 04 Jun 2019 10:22:04 +0000
Message-ID: <62654.patch.87d1ab09058d@nixpkgs.nixlore.dev>
In-Reply-To: <62654@nixpkgs.nixlore.dev>
References: <62654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62654/commits/87d1ab09058dc2a6ac493c1e4c7690b0ea9f2081
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that luarocks-nix supports installation from rockspecs, it's
possible to remove some server specifications.
---
 maintainers/scripts/luarocks-packages.csv | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/maintainers/scripts/luarocks-packages.csv b/maintainers/scripts/luarocks-packages.csv
index 08413cf2f0d2..0d6dcf13e792 100644
--- a/maintainers/scripts/luarocks-packages.csv
+++ b/maintainers/scripts/luarocks-packages.csv
@@ -35,7 +35,7 @@ luv,,,,
 luasystem,,,,
 mediator_lua,,http://luarocks.org/manifests/teto,,
 mpack,,http://luarocks.org/manifests/teto,,
-nvim-client,,http://luarocks.org/manifests/teto,,
+nvim-client,,,,
 busted,,http://luarocks.org/manifests/teto,,
-luassert,,http://luarocks.org/manifests/teto,,
+luassert,,,,
 coxpcall,,https://luarocks.org/manifests/hisham,1.17.0-1,
