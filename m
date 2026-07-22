From: "Robin Weber" <weber@b1-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] _3code: init at 0.6.3
Date: Wed, 22 Jul 2026 20:45:13 +0000
Message-ID: <544676.patch.a703020d287c@nixpkgs.nixlore.dev>
In-Reply-To: <544676@nixpkgs.nixlore.dev>
References: <544676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544676/commits/a703020d287c070764662d4372d467296e081135
X-GitHub-Login: rvveber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260722204513.e5xwhnB1UCvrSc44Gkz5aEd0SozlOwujLUVjaiNQ8uY@z>

Assisted-by: Codex (GPT-5.6 Sol)
---
 pkgs/by-name/_3/_3code/lock.json   | 88 ++++++++++++++++++++++++++++++
 pkgs/by-name/_3/_3code/package.nix | 59 ++++++++++++++++++++
 2 files changed, 147 insertions(+)
 create mode 100644 pkgs/by-name/_3/_3code/lock.json
 create mode 100644 pkgs/by-name/_3/_3code/package.nix

diff --git a/pkgs/by-name/_3/_3code/lock.json b/pkgs/by-name/_3/_3code/lock.json
new file mode 100644
index 000000000000..6991412617fc
--- /dev/null
+++ b/pkgs/by-name/_3/_3code/lock.json
@@ -0,0 +1,88 @@
+{
+  "depends": [
+    {
+      "method": "fetchzip",
+      "path": "/nix/store/3z38cvxik3b4cs8cga0az50srzgaq5bp-source",
+      "rev": "c6311c69ded3fa2971ff8129a512bd04ce7b21d7",
+      "sha256": "192q4jzcy73vwprrmqc3405g65d6zfwaysc2653mk6a88x3n021n",
+      "url": "https://github.com/capocasa/streamhttp/archive/c6311c69ded3fa2971ff8129a512bd04ce7b21d7.tar.gz",
+      "ref": "0.4.3",
+      "packages": [
+        "streamhttp"
+      ],
+      "srcDir": "src"
+    },
+    {
+      "method": "fetchzip",
+      "path": "/nix/store/qlg5baclh72lix1i4k1r4rpkf6vsi8ad-source",
+      "rev": "9b605586455c9d5ae3c7abb19594233d3c1f0a22",
+      "sha256": "11276af0ld9nya4k4il4ykv48l315ahlp459iiacm6iplf8i6rlk",
+      "url": "https://github.com/capocasa/ttty/archive/9b605586455c9d5ae3c7abb19594233d3c1f0a22.tar.gz",
+      "ref": "0.5.0",
+      "packages": [
+        "ttty"
+      ],
+      "srcDir": "src"
+    },
+    {
+      "method": "fetchzip",
+      "path": "/nix/store/1mcck56sr1h1sf8gv87m761x6f3d1k0l-source",
+      "rev": "7c6ee4bfc184d7121896a098d68b639a96df7af1",
+      "sha256": "06j8d0bjbpv1iibqlmrac4qb61ggv17hvh6nv4pbccqk1rlpxhsq",
+      "url": "https://github.com/nitely/nim-unicodedb/archive/7c6ee4bfc184d7121896a098d68b639a96df7af1.tar.gz",
+      "ref": "v0.9.0",
+      "packages": [
+        "unicodedb"
+      ],
+      "srcDir": "src"
+    },
+    {
+      "method": "fetchzip",
+      "path": "/nix/store/lnn67d58562iqs07bqd6jl39pyd6vqmy-source",
+      "rev": "8faea8ec0e2f2895ad63990c151737170ec3acbf",
+      "sha256": "02djidar4vq2w2i8g4bkpzpy22yhl2jchg2a7xfn766j8fwvmf4a",
+      "url": "https://github.com/capocasa/tinotify/archive/8faea8ec0e2f2895ad63990c151737170ec3acbf.tar.gz",
+      "ref": "0.1.4",
+      "packages": [
+        "tinotify"
+      ],
+      "srcDir": "src"
+    },
+    {
+      "method": "fetchzip",
+      "path": "/nix/store/2flkknk5gxaryxvb0hz0qlm36l4sjg7f-source",
+      "rev": "779fedd272e41bd4495af17387c7471eb9f02eff",
+      "sha256": "0jshqrspi6sy093z0wnyv0p6579f7z985vpfh1416jzr37rngfwa",
+      "url": "https://github.com/capocasa/sandwall/archive/779fedd272e41bd4495af17387c7471eb9f02eff.tar.gz",
+      "ref": "0.5.4",
+      "packages": [
+        "sandwall"
+      ],
+      "srcDir": "src"
+    },
+    {
+      "method": "fetchzip",
+      "path": "/nix/store/9l8szdmb4fpnx9jba8xb3kihl481vhx5-source",
+      "rev": "fcdc448a63cc70814df5e92de050d8225715fe0a",
+      "sha256": "0dsl5mksj0p98d8zgd41gcri4diw033fqpksn1nb8yapqz1nv50b",
+      "url": "https://github.com/forlan-ua/nim-libsha/archive/fcdc448a63cc70814df5e92de050d8225715fe0a.tar.gz",
+      "ref": "master",
+      "packages": [
+        "libsha"
+      ],
+      "srcDir": ""
+    },
+    {
+      "method": "fetchzip",
+      "path": "/nix/store/8qaywzr8nzsiddjba77nhf75hzmxx0d9-source",
+      "rev": "29aca5e519ebf5d833f63a6a2769e62ec7bfb83a",
+      "sha256": "16npqgmi2qawjxaddj9ax15rfpdc7sqc37i2r5vg23lyr6znq4wc",
+      "url": "https://github.com/nim-lang/x11/archive/29aca5e519ebf5d833f63a6a2769e62ec7bfb83a.tar.gz",
+      "ref": "1.2",
+      "packages": [
+        "x11"
+      ],
+      "srcDir": ""
+    }
+  ]
+}
diff --git a/pkgs/by-name/_3/_3code/package.nix b/pkgs/by-name/_3/_3code/package.nix
new file mode 100644
index 000000000000..a05775555857
--- /dev/null
+++ b/pkgs/by-name/_3/_3code/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildNimPackage,
+  dbus,
+  fetchFromGitHub,
+  makeWrapper,
+  openssl,
+  testers,
+}:
+
+buildNimPackage (finalAttrs: {
+  pname = "3code";
+  version = "0.6.3";
+
+  src = fetchFromGitHub {
+    owner = "capocasa";
+    repo = "3code";
+    tag = finalAttrs.version;
+    hash = "sha256-AUJH7BKa5a6ApCj2cxth9wJbZjfjl2ISdd6BnJzf+jA=";
+  };
+
+  lockFile = ./lock.json;
+
+  buildInputs = [ openssl ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postPatch = ''
+    # buildNimPackage discovers only the standard `bin` field.
+    substituteInPlace threecode.nimble \
+      --replace-fail 'namedBin["threecode"] = "3code"' 'bin = @["threecode"]'
+  '';
+
+  nimFlags = [
+    "-d:version=${finalAttrs.version}"
+  ];
+
+  doCheck = false; # Tests are not structured for buildNimPackage's test discovery.
+
+  postInstall = ''
+    mv $out/bin/threecode $out/bin/3code
+    wrapProgram $out/bin/3code \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ dbus ]}
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+  };
+
+  meta = {
+    description = "Economical coding agent for OpenAI-compatible endpoints";
+    homepage = "https://3code.capocasa.dev";
+    changelog = "https://github.com/capocasa/3code/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "3code";
+    maintainers = with lib.maintainers; [ rvveber ];
+    platforms = lib.platforms.linux;
+  };
+})
