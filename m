From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] added test to nixos/release.nix so it will be run on hydra
Date: Thu, 11 Oct 2018 01:12:37 +0000
Message-ID: <48189.patch.72635ba35908@nixpkgs.nixlore.dev>
In-Reply-To: <48189@nixpkgs.nixlore.dev>
References: <48189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48189/commits/72635ba35908a3b5a04e796f4aba0778b68da70c
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/release.nix b/nixos/release.nix
index 8016dba09152..b0bf94924f3e 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -396,6 +396,7 @@ in rec {
   tests.quake3 = callTest tests/quake3.nix {};
   tests.rabbitmq = callTest tests/rabbitmq.nix {};
   tests.radicale = callTest tests/radicale.nix {};
+  tests.redmine = callTest tests/redmine.nix {};
   tests.rspamd = callSubTests tests/rspamd.nix {};
   tests.runInMachine = callTest tests/run-in-machine.nix {};
   tests.rxe = callTest tests/rxe.nix {};
