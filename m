From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mojo-bin: 1.2.0 -> 1.3.0
Date: Mon, 28 Dec 2026 13:24:31 +0000
Message-ID: <608477.patch.2a42ebfec060@nixpkgs.nixlore.dev>
In-Reply-To: <608477@nixpkgs.nixlore.dev>
References: <608477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608477/commits/2a42ebfec0606d7119c25500999960f2dce8c167
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mojo-bin/sources.json | 66 +++++++++++++--------------
 1 file changed, 33 insertions(+), 33 deletions(-)

diff --git a/pkgs/by-name/mo/mojo-bin/sources.json b/pkgs/by-name/mo/mojo-bin/sources.json
index 2d6d0c6820e4..019dda0cdb6e 100644
--- a/pkgs/by-name/mo/mojo-bin/sources.json
+++ b/pkgs/by-name/mo/mojo-bin/sources.json
@@ -1,74 +1,74 @@
 {
-  "version": "1.2.0",
-  "mblackVersion": "26.7.0",
-  "maxVersion": "26.7.0",
+  "version": "1.3.0",
+  "mblackVersion": "26.8.0",
+  "maxVersion": "26.8.0",
   "common": {
     "maxMojoLibs": {
-      "url": "https://files.pythonhosted.org/packages/17/90/0ba44cb7ea447591858118bb9a96a0c036ac5013d86e4bd8383f0940616a/max_mojo_libs-26.7.0-py3-none-any.whl",
-      "hash": "sha256-ye6u8BoZVluEZ9qca3zVf6eHdZzllUFAsOAx0JXGMLk="
+      "url": "https://files.pythonhosted.org/packages/ec/50/38dd59f1a69857b232b924f033b4c96370889bcddf25eecf503a4915366d/max_mojo_libs-26.8.0-py3-none-any.whl",
+      "hash": "sha256-dIsDtBjwHc7aBfz2gbpjUdbdG9yQNlmXzVsudUEZqHs="
     },
     "mojoCompilerMojoLibs": {
-      "url": "https://files.pythonhosted.org/packages/3d/bb/9602cbee467102584721c700dda8033af67c3888c6c8edb6f66275c1df74/mojo_compiler_mojo_libs-1.2.0-py3-none-any.whl",
-      "hash": "sha256-PWMffnmMEdACnEqJLrrh9XQnUfrAxSavdLRaiuB8Oss="
+      "url": "https://files.pythonhosted.org/packages/4e/6b/67d6df28fb28e47c6578166feae326815cfb70b766c49ec6388396b6f726/mojo_compiler_mojo_libs-1.3.0-py3-none-any.whl",
+      "hash": "sha256-KtCTol+D9CNNf4fKA2yJiej4uoX5I0i/BQifcloGMoc="
     },
     "mblack": {
-      "url": "https://files.pythonhosted.org/packages/d7/d5/bfd1a8bcc198cc209be3602bde68f4bbe60cedaf52c616724553373b6850/mblack-26.7.0-py3-none-any.whl",
-      "hash": "sha256-p9zzzxqEObrND8aS63V4O4/TFfz9UmDg906OW6d+UTM="
+      "url": "https://files.pythonhosted.org/packages/8e/9a/078fafb67cfd05576d02d20a0fa71222de10905fd51533878da494407c5b/mblack-26.8.0-py3-none-any.whl",
+      "hash": "sha256-GN9PkdibEjtXGX+iqWjGUnxOY3SNpPIQ7q7xKOcODv0="
     }
   },
   "systems": {
     "x86_64-linux": {
       "maxCore": {
-        "url": "https://files.pythonhosted.org/packages/9e/c1/f39fe791b6fbb3cadaee5e7724dbfeb0a77ce93ff9e72c7910721388194b/max_core-26.7.0-py3-none-manylinux_2_34_x86_64.whl",
-        "hash": "sha256-Wb1MlbDkGuHwBvZatuYnBBO4Smc7n/x/toSer2fEEZo="
+        "url": "https://files.pythonhosted.org/packages/24/55/d0cf31ecad24e89841420ce431e0387aa847e87ec272985a93cd3da06803/max_core-26.8.0-py3-none-manylinux_2_34_x86_64.whl",
+        "hash": "sha256-FposnDHeJewKtuhFNNAn75upQFZ9VsgswlyoySX/B3w="
       },
       "mojo": {
-        "url": "https://files.pythonhosted.org/packages/32/d2/e44568aa7d49ef8bd160933d668d78bb8f072efd73ce58c4a180067e8b39/mojo-1.2.0-py3-none-manylinux_2_34_x86_64.whl",
-        "hash": "sha256-kuIccJBy4UQ7gXCWNVg8YuF8GzLjTw5qieXotH+TUvk="
+        "url": "https://files.pythonhosted.org/packages/c0/5e/d60b1f8974428747167560ccefcc5b396df3c9e75231fe41568d9ace8301/mojo-1.3.0-py3-none-manylinux_2_34_x86_64.whl",
+        "hash": "sha256-rrYYhZYCUaj699lWbgs+EgE5KJV/dMdEo58p8pqpXD0="
       },
       "mojoCompiler": {
-        "url": "https://files.pythonhosted.org/packages/54/8b/2758e8a2207793613d386f41e36f2bfd28837b157a659518c7b7474f7eb3/mojo_compiler-1.2.0-py3-none-manylinux_2_34_x86_64.whl",
-        "hash": "sha256-PuNKOybGzMqpUjoOjbj2e+qVRJfXgtl8nmHDxOy9rHs="
+        "url": "https://files.pythonhosted.org/packages/ed/41/b58cfd8b30d5a51fe2ea60ae94c3302e6e2a975684857d36b46546e40374/mojo_compiler-1.3.0-py3-none-manylinux_2_34_x86_64.whl",
+        "hash": "sha256-GFmnx6Xx5Cj4fwZwZzB5AWaOSkdoL5UR0+coTQ6cBTU="
       },
       "mojoLldbLibs": {
-        "url": "https://files.pythonhosted.org/packages/39/79/320ed56b180e553f04329e0b94dffe9dbfed79c0439f5824fcac9d56fe6c/mojo_lldb_libs-1.2.0-py3-none-manylinux_2_34_x86_64.whl",
-        "hash": "sha256-Jbnxhu755Q0NMxsulmaw1VDNJ39iIjl5vQJaj4uQ78o="
+        "url": "https://files.pythonhosted.org/packages/a4/0b/fb4e84297cdcde64ebf29c648064ab55b2dab080ba787339aad7a4569eac/mojo_lldb_libs-1.3.0-py3-none-manylinux_2_34_x86_64.whl",
+        "hash": "sha256-PcyFLIu2R1u2Tq+4AuP8AXRxQ1wrezaQzdXJBTsIWKw="
       }
     },
     "aarch64-linux": {
       "maxCore": {
-        "url": "https://files.pythonhosted.org/packages/9d/1b/a67463c6d75fdf63b23b13df1fb2ba643a02b7c6974554b5d09a6dac13da/max_core-26.7.0-py3-none-manylinux_2_34_aarch64.whl",
-        "hash": "sha256-9KTJVRxA4abOzOLW6XrvUpheetgBcPNCcyzVWUlG0PI="
+        "url": "https://files.pythonhosted.org/packages/c2/2a/92e46a746d091899786db61f6b9d4baac9c79b9f9cfaccfff55a2ec2731a/max_core-26.8.0-py3-none-manylinux_2_34_aarch64.whl",
+        "hash": "sha256-ZcT6vVcLochJvb2dHueLFEGwrgKUK8RcXk7Od9euPfg="
       },
       "mojo": {
-        "url": "https://files.pythonhosted.org/packages/83/82/8e6119c6f7f84fa6b45f09fc053bcdf461f238c9def78b35b63591fa847e/mojo-1.2.0-py3-none-manylinux_2_34_aarch64.whl",
-        "hash": "sha256-y1SUL9mb40bvJzzJvq5faSxYGV3L43mFlrLnNo1PcZw="
+        "url": "https://files.pythonhosted.org/packages/47/23/c485399eddbe3ca52e84cb9ed1c333494504a5f14aa1fdb0b1af80000569/mojo-1.3.0-py3-none-manylinux_2_34_aarch64.whl",
+        "hash": "sha256-xSbYxV/wA6zQWdBtvxACZI+STqMzrtb+W+cse4Uxht8="
       },
       "mojoCompiler": {
-        "url": "https://files.pythonhosted.org/packages/62/c6/c716f593f140abf9cf40dd44a1b6a4745ead22cd3fd03cc856b024e6c799/mojo_compiler-1.2.0-py3-none-manylinux_2_34_aarch64.whl",
-        "hash": "sha256-ctb4MhpQE2lFWYq0uYdOmYC9AxA7+TVFREtESJGeSMk="
+        "url": "https://files.pythonhosted.org/packages/31/23/477b8c2d7e1c60f621f21896f7af4b2917de3cbe2636097a85de10d86ee3/mojo_compiler-1.3.0-py3-none-manylinux_2_34_aarch64.whl",
+        "hash": "sha256-xRo52D0q6tFZ4L3GDR9ILlDXNWNqgHNOFaPd4O7wKlg="
       },
       "mojoLldbLibs": {
-        "url": "https://files.pythonhosted.org/packages/ab/d2/b3c38e08d887d35142d3b4a437b97c8006f107f38c131550be3ba43ea435/mojo_lldb_libs-1.2.0-py3-none-manylinux_2_34_aarch64.whl",
-        "hash": "sha256-lo1ajgTdGMNTsLqPphweNK55hunM2ILtqM2RRz4a6Rw="
+        "url": "https://files.pythonhosted.org/packages/0b/37/b5019af358cb891040a627ce0d94d92436d713f8c09b6b26b815a6b50126/mojo_lldb_libs-1.3.0-py3-none-manylinux_2_34_aarch64.whl",
+        "hash": "sha256-8ULBozmrST0HCGJXLkY9BtrntGYLKJCtKAq877Y1H0g="
       }
     },
     "aarch64-darwin": {
       "maxCore": {
-        "url": "https://files.pythonhosted.org/packages/13/ba/d732958bca0ea0d8e29fbaa36e2b73fe450baf464b8fe4815cb7df731a42/max_core-26.7.0-py3-none-macosx_13_0_arm64.whl",
-        "hash": "sha256-QbJjRXtSfrlqXGm5yEVjfRabeCHHGDfoLcu5soFmgSM="
+        "url": "https://files.pythonhosted.org/packages/27/0d/32557174bb19b2f52d753dccb9284a7cef7a6b50203c2897dbf200abed76/max_core-26.8.0-py3-none-macosx_13_0_arm64.whl",
+        "hash": "sha256-5i2QPsJJBtP8wV+gtSUpKYxc/Zmce3PzqGBjVnZlBlo="
       },
       "mojo": {
-        "url": "https://files.pythonhosted.org/packages/d0/64/6889babfad953d22620594064651fe8165ddb0074ba5a901d1bea1d059dd/mojo-1.2.0-py3-none-macosx_13_0_arm64.whl",
-        "hash": "sha256-6QvNDjofatUwbWrxvTprvNhJ3f0GxmVSpEQGgr9vcDo="
+        "url": "https://files.pythonhosted.org/packages/03/28/7a9e7da9043fec4813f6ade3e6e836b0fc11f81245a628345b2185076657/mojo-1.3.0-py3-none-macosx_13_0_arm64.whl",
+        "hash": "sha256-DZIaEGMDNvYgX7pP3+NX28F7R0e7mJB39znZuc7hsPI="
       },
       "mojoCompiler": {
-        "url": "https://files.pythonhosted.org/packages/d6/0c/df22d1807e2bddebd992caee411e6cbe0c5d41834e36bff883f4a7d95fc3/mojo_compiler-1.2.0-py3-none-macosx_13_0_arm64.whl",
-        "hash": "sha256-vBd32bPPRSLuITzIOHaxlVSZrsKqjdinXOR38M0iepA="
+        "url": "https://files.pythonhosted.org/packages/2b/ef/a29c29fa2d0e2ade8134cedd41ba1ac0a3f3d91d7eaa46f4c5126c59d493/mojo_compiler-1.3.0-py3-none-macosx_13_0_arm64.whl",
+        "hash": "sha256-R7tZqdtJm7/bGNUkqEii/e6o07sgg+Y8pVqC20BI7/g="
       },
       "mojoLldbLibs": {
-        "url": "https://files.pythonhosted.org/packages/a1/ee/f40b38b0638d15371181e011b812d26d53877fd2dfd49ad687fc66ec3ac5/mojo_lldb_libs-1.2.0-py3-none-macosx_13_0_arm64.whl",
-        "hash": "sha256-3CkOflbVYNnWclou7HZIz2mysVvF0l88mijVskQdEWA="
+        "url": "https://files.pythonhosted.org/packages/0e/f9/518b5266f4210246388d650f538f551094fc0ae4802d6c8160cf314c3060/mojo_lldb_libs-1.3.0-py3-none-macosx_13_0_arm64.whl",
+        "hash": "sha256-vL9IcJiBigZYczz4wytY/dCoVBos/cY+dwH+x8L85Ts="
       }
     }
   }
