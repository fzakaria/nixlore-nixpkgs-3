From: =?utf-8?b?0JTQsNC90LjQu9C+INCT0LvQuNC90YHRjNC60LjQuSAoRGFueWxvIEhseW5z?= =?utf-8?b?a3lpKQ==?= <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix typo in networking.interfaces.<name?>.virtual
Date: Tue, 13 Sep 2016 03:11:03 +0000
Message-ID: <18548.patch.d767ad1bf52b@nixpkgs.nixlore.dev>
In-Reply-To: <18548@nixpkgs.nixlore.dev>
References: <18548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18548/commits/d767ad1bf52b9d5258d42a5a9e576b62d374e1c0
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/network-interfaces.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index c52bd904caec..dc62cae24c7a 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -231,7 +231,7 @@ let
         type = types.bool;
         description = ''
           Whether this interface is virtual and should be created by tunctl.
-          This is mainly useful for creating bridges between a host a virtual
+          This is mainly useful for creating bridges between a host and a virtual
           network such as VPN or a virtual machine.
         '';
       };
