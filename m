From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] firefox-bin-unwrapped: 162.0.1 -> 162.0.2
Date: Mon, 21 Dec 2026 19:20:26 +0000
Message-ID: <605660.patch.82b712c93c7f@nixpkgs.nixlore.dev>
In-Reply-To: <605660@nixpkgs.nixlore.dev>
References: <605660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605660/commits/82b712c93c7fe105421c07a52287519a148c31f6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.firefox.com/en-US/firefox/162.0.2/releasenotes/

(cherry picked from commit bc2b99cd0e6d89a05dc3f302e666e1b91f99486b)
---
 .../browsers/firefox-bin/release_sources.nix  | 1238 ++++++++---------
 1 file changed, 619 insertions(+), 619 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix b/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix
index 16f4546e37c9..62243d4459d8 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix
@@ -1,1859 +1,1859 @@
 {
-  version = "162.0.1";
+  version = "162.0.2";
   sources = [
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/ach/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/ach/firefox-162.0.2.tar.xz";
       locale = "ach";
       arch = "linux-x86_64";
-      sha256 = "8ee5a18155ec602258401d935d51c5ddd5d92ebc19fea6e6bab622722c067a3f";
+      sha256 = "13c1227f90dbbdb860f3102f3b8f328969fc1ceb939ccb7fbfb18bddb6b7c62a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/af/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/af/firefox-162.0.2.tar.xz";
       locale = "af";
       arch = "linux-x86_64";
-      sha256 = "11adf448bb4c3ad9fa68ef75db1521dc74e696d1972652875b369932788c55dd";
+      sha256 = "33cb5ffa871dc8ae7564cb2366fb2493c16592c35154e9bbccfab0685e2cdddd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/an/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/an/firefox-162.0.2.tar.xz";
       locale = "an";
       arch = "linux-x86_64";
-      sha256 = "f1bad263bc3da05b5716c80e3fc74ca26ebffc2c2ed28bb5b66f79730aa0a625";
+      sha256 = "e30d19b6f2aa096d8b1afc1cccc2399ba1bbc23204ce99784bf1c85838708d61";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/ar/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/ar/firefox-162.0.2.tar.xz";
       locale = "ar";
       arch = "linux-x86_64";
-      sha256 = "8e4690fb9a5acc1552010bb3543f78cc909da43b371f928ab1b02d5a72125e30";
+      sha256 = "28f6aac3e2a8a0427e38b8a28ccd3d3b0b3644f257afb83d1f73aa325f0ec501";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/ast/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/ast/firefox-162.0.2.tar.xz";
       locale = "ast";
       arch = "linux-x86_64";
-      sha256 = "08687e83d38fbb5843dc9e0ceb26e568f4486566074c8b36d09a1a372d687096";
+      sha256 = "d9e5fbb03d92b479090956775ff7b6e1df28628db6fe6fae4fe87b18c4a2c391";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/az/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/az/firefox-162.0.2.tar.xz";
       locale = "az";
       arch = "linux-x86_64";
-      sha256 = "71b3997dc746ecf4c351979a93cd6dd5d577c4e2df6b681dd2f1e59ab128caa8";
+      sha256 = "b55aa23bd3a57b65f55c8e6a2927598ee2013fdd4c17390e6242d3d891b15dab";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/be/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/be/firefox-162.0.2.tar.xz";
       locale = "be";
       arch = "linux-x86_64";
-      sha256 = "35c68d5a693d642a1b8632c0741ed070eb492db64840436a6e80c62daed0fb41";
+      sha256 = "597c2ca6f7ce4b666d40c0af47f3ffef9298e4789548f75bb21f5ba051a80962";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/bg/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/bg/firefox-162.0.2.tar.xz";
       locale = "bg";
       arch = "linux-x86_64";
-      sha256 = "03090e54469b5d0a79e6d7558eba21cfe330b755ba12b0a9916143e73c191611";
+      sha256 = "2d6f2efbf0ebede4328dd829b6b196443f80ef071fb867102283096eebcb7846";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/bn/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/bn/firefox-162.0.2.tar.xz";
       locale = "bn";
       arch = "linux-x86_64";
-      sha256 = "c7f5a38199156a7f3330e91d179c7d935c5400251378542a60aea54adee82389";
+      sha256 = "bcabe08c2f8cdf56b07c5ff1ada15e8a783e04e95b8120766d3cbf3d823db58e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/br/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/br/firefox-162.0.2.tar.xz";
       locale = "br";
       arch = "linux-x86_64";
-      sha256 = "411d5248308648769df9f6d2b74151e2153a0f9848f53fcc80c07484eabe6782";
+      sha256 = "1be545d49103ee5a16a83887e9a408d6f87d6570cfcec5b34cb01743b5a3c185";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/bs/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/bs/firefox-162.0.2.tar.xz";
       locale = "bs";
       arch = "linux-x86_64";
-      sha256 = "cf3b25e23c466ac790c5f858aacf3dd626117183a66630823b866cd11d5bf516";
+      sha256 = "080dcbb7f84ae3a3a7ac1cf3a9a6a3ea11f24ef7b18665504462c3fedbefc112";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/ca-valencia/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/ca-valencia/firefox-162.0.2.tar.xz";
       locale = "ca-valencia";
       arch = "linux-x86_64";
-      sha256 = "952907ce083cf574e734f0e8b2b0883dd522dfd8a4ad9a0d49a09b98641abc0d";
+      sha256 = "23809607a9245a77ebfd6a5732c931c4ce1a8023975b3745bc5407cfda0fc98d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/ca/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/ca/firefox-162.0.2.tar.xz";
       locale = "ca";
       arch = "linux-x86_64";
-      sha256 = "171a1114e93429ca730080ef4593c0d0aae7e866e27a8923c4f44dfb7c2c961a";
+      sha256 = "b7a5f18f24392f259e9e91d8ff2ca664c079c43561493d6f0a512466d80f6a9b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/cak/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/cak/firefox-162.0.2.tar.xz";
       locale = "cak";
       arch = "linux-x86_64";
-      sha256 = "2e1c5539724ad3903bc2dc8e61dd57ea4644bba82fa294819a79de9c64ff9d2a";
+      sha256 = "fa3efd89f53bf2ae6b53057fb59718ed5a7b6d9568ceb0a5106368fc08444181";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/cs/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/cs/firefox-162.0.2.tar.xz";
       locale = "cs";
       arch = "linux-x86_64";
-      sha256 = "c74b5d930a4e62991860fc74a54a340dd9b7d7a7cda87e976f8563ac21807da8";
+      sha256 = "8305093e0b0d162cfe0b231ce296fb1f35c32d60a0a57a944c8ebe728a15de50";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/cy/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/cy/firefox-162.0.2.tar.xz";
       locale = "cy";
       arch = "linux-x86_64";
-      sha256 = "bde63736cb25d0ab8f27f3a2f01b41d20332799ee6223362ea979217218e171c";
+      sha256 = "a6f727325cf695024f53cdbd2822061150862a56c0989d95e64aac43cd0c1612";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/da/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/da/firefox-162.0.2.tar.xz";
       locale = "da";
       arch = "linux-x86_64";
-      sha256 = "fb344ff5ec6cac6c161bfd2e8af7ce552509d4baf13bf693619e371f5b95b4de";
+      sha256 = "46c4c74f772395c4bae7886dcf3751c52335b30fb5167d588f9e5e332a16f2c7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/de/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/de/firefox-162.0.2.tar.xz";
       locale = "de";
       arch = "linux-x86_64";
-      sha256 = "aa0515a627c5177b53ba2feee39321f475c3a6cb2ba93338d093bc23e69cf423";
+      sha256 = "4ee31e4caae8679d96b0b5bac23ab2c8ba24bf05aeb6e37bc89dbb041a29b0b9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/dsb/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/dsb/firefox-162.0.2.tar.xz";
       locale = "dsb";
       arch = "linux-x86_64";
-      sha256 = "609a3c38cb3ee3f940e20fc1086418fa0a369cd33301af1a14f40ee1a65cf831";
+      sha256 = "12c819bcab37cd3e9e69bfc26177f4239e4f58eca339206d1e9222d2f307fbe8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/el/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/el/firefox-162.0.2.tar.xz";
       locale = "el";
       arch = "linux-x86_64";
-      sha256 = "731577dc73f3c50bd448f7d430ba40ba5629c444d6f787e90998f07bedc27c09";
+      sha256 = "657f2d6cd86cc66dba1b22c818cbcd844a58fe1c9f65418a80a0b1a906cffe79";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/en-CA/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/en-CA/firefox-162.0.2.tar.xz";
       locale = "en-CA";
       arch = "linux-x86_64";
-      sha256 = "29b3a3c4d1ab8c82197144deeed65fda3e46ce71793f4c8af35107d4549bb362";
+      sha256 = "6996a996b36e6f058ea775caa34b6248bb97341d19db210e30cb133cca03d007";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/en-GB/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/en-GB/firefox-162.0.2.tar.xz";
       locale = "en-GB";
       arch = "linux-x86_64";
-      sha256 = "b2a95504ffe5085967ba71967ee61064c4fcbb3f0b351765561ea08f7b3fe2b3";
+      sha256 = "aad7f089dca51326c6c37bbb3cb3afda4e3b7537621206aa87620ae3e468ca54";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/en-US/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/en-US/firefox-162.0.2.tar.xz";
       locale = "en-US";
       arch = "linux-x86_64";
-      sha256 = "0bba1f8c3c0187f1a1fff7de07ff4eb25a6524eb8ed2de8d638a2eed1e310d1a";
+      sha256 = "3d49013a713e8b3d17782bfc691fc1990f8a29b95c6548b6916b9c7a15106a31";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/eo/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/eo/firefox-162.0.2.tar.xz";
       locale = "eo";
       arch = "linux-x86_64";
-      sha256 = "b342587913488078621c1dd749d06249f25fb74a26bb6e9d37462849e910968f";
+      sha256 = "22ccd159f9cdd72373b7aee87b722293346123d63cb40a99c94d7086739e5373";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/es-AR/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/es-AR/firefox-162.0.2.tar.xz";
       locale = "es-AR";
       arch = "linux-x86_64";
-      sha256 = "fb9a0c851b8f4b01786ccfe05760557fa6d276f130b3d00fa59073a786d75741";
+      sha256 = "b97d160d86f6aa3765ece4a43521999d2b324b368b081ffcb513f7f9977ac55c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/es-CL/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/es-CL/firefox-162.0.2.tar.xz";
       locale = "es-CL";
       arch = "linux-x86_64";
-      sha256 = "59888f11c8c77b1b553aa38d71c0b78edcc89cc04c8881d8d65071316ef04fe6";
+      sha256 = "1805ccd923cbc9b92ca22a0980bd202c1ecc9c8e1743c4640ef37952e7f6c50a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/es-ES/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/es-ES/firefox-162.0.2.tar.xz";
       locale = "es-ES";
       arch = "linux-x86_64";
-      sha256 = "04da15e31f60446e608f5ffe870c52f0a4e56c2f7ff43190648b0b1d9186b6d7";
+      sha256 = "132c31b1e4d8c9072e97bafc0718e2ca68c962cec021da55721425da0098c04d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/es-MX/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/es-MX/firefox-162.0.2.tar.xz";
       locale = "es-MX";
       arch = "linux-x86_64";
-      sha256 = "9937a91427c06c03f2f4d01bcaba0e3c68c65985181e4025d2ceb36deb8ace24";
+      sha256 = "2452e9de9229b0083f46b137a2369395d5b5cc0a3e740b3bd5aadff6dab76d20";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/et/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/et/firefox-162.0.2.tar.xz";
       locale = "et";
       arch = "linux-x86_64";
-      sha256 = "85b05d7cfa57451781f6311c14d27926ff4b87fa363e0959cd6de54c6333b359";
+      sha256 = "0ec908a770696d06286e3803bb5aed4c51c5c86861e91b79f7637f1686f6bf48";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/eu/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/eu/firefox-162.0.2.tar.xz";
       locale = "eu";
       arch = "linux-x86_64";
-      sha256 = "48c5cb1da02c8df9f6b0c3d28e95e3822208769c56d6bf99a016ebdb44682b0c";
+      sha256 = "6f2432c0b1932332cb73fd9e13cd0828e3a2e078c6eb4adf01dfdf764b99ca0a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/fa/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/fa/firefox-162.0.2.tar.xz";
       locale = "fa";
       arch = "linux-x86_64";
-      sha256 = "0e9fff02d16020164f831f643e524e680af1f112b8a6b558f528d3aec2bd8b87";
+      sha256 = "c8d7c0865bbfb5fd6158cbd8346d29092ef721b9429e59bf01cad1c740d28d51";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/ff/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/ff/firefox-162.0.2.tar.xz";
       locale = "ff";
       arch = "linux-x86_64";
-      sha256 = "ef76b259f1e09a007eccea7d0da215e5bdf273f556b299cace5e700c7fa4a10b";
+      sha256 = "391de96eab9595a4c6e39cc5e5e7ea2bcd13fc6722585fc7efcaa9d94e35f80e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/fi/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/fi/firefox-162.0.2.tar.xz";
       locale = "fi";
       arch = "linux-x86_64";
-      sha256 = "91f0c23eef6b057864919a8ae3b44c7819ded68df0f80a481440aa598484fe64";
+      sha256 = "3792a9047e89eaafea10f118ca6d5194c454be83b319174e7711dd8304970309";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/fr/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/fr/firefox-162.0.2.tar.xz";
       locale = "fr";
       arch = "linux-x86_64";
-      sha256 = "fe0d616f9a8cb0c93a666fb37abb322ed29c94eb03d56b38bb5a927b782a89cd";
+      sha256 = "7c9f5a477bf0be79a67236c28edd5367eb8039345365db503a4eceab72a67156";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/fur/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/fur/firefox-162.0.2.tar.xz";
       locale = "fur";
       arch = "linux-x86_64";
-      sha256 = "b94be3c65914ec5f5db6efaba2fe4fcdba3b21d88c1241b55f716dd3efb01505";
+      sha256 = "64743b2b4505d74fa4fee40cbc06ea46c35311cc01ddd079ccaabaee8157736f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/fy-NL/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/fy-NL/firefox-162.0.2.tar.xz";
       locale = "fy-NL";
       arch = "linux-x86_64";
-      sha256 = "0373646ed3965c58099d3aaf843b63705b703701c5b98afa12eab27fc686fbe4";
+      sha256 = "0f37d2df431e8f2a4e499be47dc0ad8ace4a0849aec5c87a626370a94559750d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/ga-IE/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/ga-IE/firefox-162.0.2.tar.xz";
       locale = "ga-IE";
       arch = "linux-x86_64";
-      sha256 = "85e49babfc0e9533fbf95d7c52dd7624bc321b4744e770dfa9fb2353403ed5f7";
+      sha256 = "6823c5b5ee04586e227f23356ecc7d7ff3aaaaf0e2b3004a000ac7cf343bcb27";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/gd/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/gd/firefox-162.0.2.tar.xz";
       locale = "gd";
       arch = "linux-x86_64";
-      sha256 = "380344218b92a1af3f1ae57be76e69538e08b5337b2f7ecc7e7ec647efdade96";
+      sha256 = "f4f08f7eadee9ff2c7137411ec92ea5800f28d5aa7409bf6dc6bf0b7bb96f8d6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/gl/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/gl/firefox-162.0.2.tar.xz";
       locale = "gl";
       arch = "linux-x86_64";
-      sha256 = "a5a60b733662f8a3a6d90a4cfa5dc148865afc064b8baeaf0aea84bb42766ec8";
+      sha256 = "110150c25178efe7e331313615ff1618817138b8979e64f9454714f5cd7236e6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/gn/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/gn/firefox-162.0.2.tar.xz";
       locale = "gn";
       arch = "linux-x86_64";
-      sha256 = "f2f7091fa0527726cc5bf4f9caa723fa63d644b593599a4d8e642dba32bf623a";
+      sha256 = "53920330b6bb4d239ead161d274d7a615b54bfac2845a86349f45004e52e6dce";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/gu-IN/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/gu-IN/firefox-162.0.2.tar.xz";
       locale = "gu-IN";
       arch = "linux-x86_64";
-      sha256 = "4f33af07e7275c169cc44426eb9e2b725f01618a93c6d6dbd3704747b0302174";
+      sha256 = "d2aff472ffff1f460c6ff7346b0246b2acd9ead236db077537acd652a4aa8f53";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/he/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/he/firefox-162.0.2.tar.xz";
       locale = "he";
       arch = "linux-x86_64";
-      sha256 = "bed5728dfcdce04f4c969f99b1c53c75a55dec545cb0302ced441522516c0bbc";
+      sha256 = "3af9d719e7ee5e00bf6dc85aee70db31c3ad12717ebbd5072f184e6b6d88c9b4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/hi-IN/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/hi-IN/firefox-162.0.2.tar.xz";
       locale = "hi-IN";
       arch = "linux-x86_64";
-      sha256 = "1cc5ea64b5a2a5ddf8c6805483a667b2cffca0b53d9be48b37d60a3d6fe007f9";
+      sha256 = "b1c694516786f413885dc803a2cd0284b630f5136cb7997b01f06e9038bfb61d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/hr/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/hr/firefox-162.0.2.tar.xz";
       locale = "hr";
       arch = "linux-x86_64";
-      sha256 = "ff52d9299306beb65168bd5d82706dd3979ab775422435cde858f5b097fc2c26";
+      sha256 = "63dd536e07a0759d1c2c273782b0fe8328930988e5e3b8dbdaf54813716f595b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/hsb/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/hsb/firefox-162.0.2.tar.xz";
       locale = "hsb";
       arch = "linux-x86_64";
-      sha256 = "e8e8354d2dc3a62e5ab357a3dc0e2391491c81a9c7fb0524afa9ad0bd4dc17a9";
+      sha256 = "ee6196a771b863681f4c2439e74c129a1d31a8f356f35ef4f206f77f48bd063e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/hu/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/hu/firefox-162.0.2.tar.xz";
       locale = "hu";
       arch = "linux-x86_64";
-      sha256 = "1335e646f777c0109886a5f5cf13e30ace65b76543a10ab14c69a0d1a48fccac";
+      sha256 = "2d6137fda9d137d25462899e119f564fc505dbc27c20aa65202ab56027d77bdd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/hy-AM/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/hy-AM/firefox-162.0.2.tar.xz";
       locale = "hy-AM";
       arch = "linux-x86_64";
-      sha256 = "876d751e5787143b5e7c69abd65764465dd8e9285e3fa0a7d485dab296ca691d";
+      sha256 = "cb31f6c55feb7a019206a8fbdbecf45abaee305fd7445a6702bcd5715e0fa50b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/ia/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/ia/firefox-162.0.2.tar.xz";
       locale = "ia";
       arch = "linux-x86_64";
-      sha256 = "a0e8c61170726c14f2c639a3350fa736f8a63d097b009be6eed93668d94e7f37";
+      sha256 = "499140927fc5ab2e9dff286c81d81ffd10c7dc4147215798a66dbbb11e09b7b6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/id/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/id/firefox-162.0.2.tar.xz";
       locale = "id";
       arch = "linux-x86_64";
-      sha256 = "ec5b26bd2b7ae3f5ee281f093aaa7d8b3538cdcb77c6d44c7b4df34435c155c2";
+      sha256 = "d8c3d1460872064b97ed89efc77055a3dd9cf2ba8c7799f8761f39d8401d8d61";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/is/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/is/firefox-162.0.2.tar.xz";
       locale = "is";
       arch = "linux-x86_64";
-      sha256 = "9a22fdb5cf5d34fa9755247d249ad6cffdba06d1bf98e0043fb245803dff81d6";
+      sha256 = "71973c2c5ebfc3a70f1231ada9a4fdaa7294364949116c427bfa1c13a5a8d8f5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/it/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/it/firefox-162.0.2.tar.xz";
       locale = "it";
       arch = "linux-x86_64";
-      sha256 = "3f7406f456f00727798ae37b8286be7e3e4e946c44d41b74dd389765366848e9";
+      sha256 = "201ad6c1a95d5f678c7237ddc46ade09f44c19654568a1051ca8cb5cbc6ae7c7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/ja/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/ja/firefox-162.0.2.tar.xz";
       locale = "ja";
       arch = "linux-x86_64";
-      sha256 = "67980b57ed84cef6a7a638487e0dd802e79c40ab452c9a37b7ed2f23ac5e0ea2";
+      sha256 = "cf037f6a54227c1c5a22547186c069b1b898495306a6b4d9ef734b99941670dd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/ka/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/ka/firefox-162.0.2.tar.xz";
       locale = "ka";
       arch = "linux-x86_64";
-      sha256 = "72b220664cc35a17c154f3fe8fe6b16f0fdf5cfbf44f1b95a7dda42cb1f097a2";
+      sha256 = "456be9f25aadbd42f0786e53aa1ae0e80b2401ff7527ead829e3304665342086";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/kab/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/kab/firefox-162.0.2.tar.xz";
       locale = "kab";
       arch = "linux-x86_64";
-      sha256 = "381442541f13eec4071fe92ddb34e7e728990ba0bc44fb96697a59737a6d4259";
+      sha256 = "512d38feb62a477bb3b645b8e3baae5c9489940affba7a5ef3c31db2ec9d7660";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/kk/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/kk/firefox-162.0.2.tar.xz";
       locale = "kk";
       arch = "linux-x86_64";
-      sha256 = "85b64d6b3845e09f06b4627a270ea36566b6201070db42890f74e6012597cfbc";
+      sha256 = "adca6b30cde16cb220a6a3fac21073edd8adf5ea4c0cad8786087a8a0a4aa1d2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/km/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/km/firefox-162.0.2.tar.xz";
       locale = "km";
       arch = "linux-x86_64";
-      sha256 = "989e10092c8c3df8830ae945275f048da31e715b1030c0d6f96266f555616542";
+      sha256 = "a4a169fff6efbb382cf0065186c5d6065095039c31ff1fb3d4a38c98bdf7465f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/kn/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/kn/firefox-162.0.2.tar.xz";
       locale = "kn";
       arch = "linux-x86_64";
-      sha256 = "6c725b4b99749ff78c8b29e8a11db144dc8655724724a3d9540accb803eacf05";
+      sha256 = "2a041f8e11f3c63cadf5c3d00c014c2c4104d3ad3c678f129a3106dbdbdca397";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/ko/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/ko/firefox-162.0.2.tar.xz";
       locale = "ko";
       arch = "linux-x86_64";
-      sha256 = "9cb7febddd2a573e7bd2620a3afab22a2e5cc64184a284b9edb056216bf487a9";
+      sha256 = "a1360b8279c5e8c9f33597df5d7e103a21a946cd63c270e8655d1b59e494bb58";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/lij/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/lij/firefox-162.0.2.tar.xz";
       locale = "lij";
       arch = "linux-x86_64";
-      sha256 = "97cc0c5b77bc92c239ae9387448c16dbf1a0781f301236eacf65525e1104190e";
+      sha256 = "e47615eb1ed47f83142a21dcb828e6ec6f54d12e471bdcac89901eabd19f6a9e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/lt/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/lt/firefox-162.0.2.tar.xz";
       locale = "lt";
       arch = "linux-x86_64";
-      sha256 = "9a4e95eb314480822fc275e3ba311c4e21031f60a8db6d9dfdf5f7bc4c4c5009";
+      sha256 = "bfc09dc3bf05cfb17e11323a735e350da9f5826862de61380faa1500c23a0225";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/lv/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/lv/firefox-162.0.2.tar.xz";
       locale = "lv";
       arch = "linux-x86_64";
-      sha256 = "bfd4a81dc0c7591bf598a9abd3a513211733c6f65ba77f5c9ecc748e9e7f82ec";
+      sha256 = "d0a0e6560955f0b243b23019b3a01b1005c91591871fb42ebbfb2da2fc9093f9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/mk/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/mk/firefox-162.0.2.tar.xz";
       locale = "mk";
       arch = "linux-x86_64";
-      sha256 = "77eab646c8981973d95163442139f3c09d7fcfc1973de134a036f8e7630e973c";
+      sha256 = "63a956d82ab1953b01da043fa9b7886fd80129362e0279c5e6542416bbc52645";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/mr/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/mr/firefox-162.0.2.tar.xz";
       locale = "mr";
       arch = "linux-x86_64";
-      sha256 = "bbd94955ba6a503b44755b9812792506368fe5df9ec655f355a196e2a05a69d3";
+      sha256 = "136681aa940f07acffd9c9baa8451fb8bcf945badc0429fbcf583b6f7fce14f0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/ms/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/ms/firefox-162.0.2.tar.xz";
       locale = "ms";
       arch = "linux-x86_64";
-      sha256 = "2f5b1e6527fef88cdc18c2bff485bb4baa23da96c5044c76a7bc5576f41d261c";
+      sha256 = "c8210b49ef56e33539df6fba07155a4b6608253156abf3b25ffea24b8d5e799d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/my/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/my/firefox-162.0.2.tar.xz";
       locale = "my";
       arch = "linux-x86_64";
-      sha256 = "da83dee9f7c07d5a11cf14b16890659ff5fd2f045a3bfb90e3c1853450e104ea";
+      sha256 = "cf5f0526bcc0a258d2241cfa1e80f5e37f7bf72a32be8f102b09377f5453e8c6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/nb-NO/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/nb-NO/firefox-162.0.2.tar.xz";
       locale = "nb-NO";
       arch = "linux-x86_64";
-      sha256 = "491c473113a352f8e1fa7368d2a67b23f3b3efd9961b6daef4ef2a715a20d682";
+      sha256 = "0d880cbac7045268e7029ad4405ac62f4c3a1a0d0bd643314a4a555717068111";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/ne-NP/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/ne-NP/firefox-162.0.2.tar.xz";
       locale = "ne-NP";
       arch = "linux-x86_64";
-      sha256 = "594b2c1a87e42c63d3a943a98a38b194fc69f2a77521507a3bac6ca587386445";
+      sha256 = "3b0eb9f1bb0d28161ce31a232c313f82e8e399f9f9c8e5b74101bdf2b51f7557";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/nl/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/nl/firefox-162.0.2.tar.xz";
       locale = "nl";
       arch = "linux-x86_64";
-      sha256 = "f9c95493f817e927111cc08c9602b5969a82b9619bb14c876fe340e749ad4070";
+      sha256 = "a62314d0036d161165843f6c0c8f20608770c644950f997930b943582520177f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/nn-NO/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/nn-NO/firefox-162.0.2.tar.xz";
       locale = "nn-NO";
       arch = "linux-x86_64";
-      sha256 = "90cf1997176166929889245bd4b45266b843a67b433cd1ef2aacf681e7f523ce";
+      sha256 = "2da23c06a1cdb05dfca66a6056100b5d3edf4045594259e7bc18a97c14b78838";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/oc/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/oc/firefox-162.0.2.tar.xz";
       locale = "oc";
       arch = "linux-x86_64";
-      sha256 = "9a8c1ecdd65b1d89f686f64d82c6bb341b5fa8378d079baf76789a30ff5010bc";
+      sha256 = "e677e43b65a97b6bdbfcc9cad77e63994300f420f34a4cd6a016d934e9c0c745";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/pa-IN/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/pa-IN/firefox-162.0.2.tar.xz";
       locale = "pa-IN";
       arch = "linux-x86_64";
-      sha256 = "e5f0a36d9845696a61bfa3679fd4af6f5f3fd38d7c0f976a2106c7aa5a38c003";
+      sha256 = "2bf66a2b3f21e8571028c35bcf70b2710917e47f6486a2023554aa1a4f83b147";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/pl/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/pl/firefox-162.0.2.tar.xz";
       locale = "pl";
       arch = "linux-x86_64";
-      sha256 = "48c3e0a8db1df2a0cfda9a0a98c48a4a6fcd002c0b1b5c5e9d4ed5db5b9175cd";
+      sha256 = "f6647aa7a56f25bd51ebd9d0efa70c3b4733d5ab28f65aade5b23f444e9139b2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/pt-BR/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/pt-BR/firefox-162.0.2.tar.xz";
       locale = "pt-BR";
       arch = "linux-x86_64";
-      sha256 = "3bcf2f67b6715f97db6b0e9627c51dca18cad80adc1c3c42fa88d7c86e0557f4";
+      sha256 = "6b5de94be404699c62b8858302b3c28e03f401613296de5bbab1d127d231edf3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/pt-PT/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/pt-PT/firefox-162.0.2.tar.xz";
       locale = "pt-PT";
       arch = "linux-x86_64";
-      sha256 = "e6cd2226f405f36e9c5331a4a6243ffe4e665e48f881e4f0f787f788b3ea1ad1";
+      sha256 = "4356dce3e728377352a71de36c0dbac6d10ddf7c0d01b770b85639798b7b0ff3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/rm/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/rm/firefox-162.0.2.tar.xz";
       locale = "rm";
       arch = "linux-x86_64";
-      sha256 = "0bb27f6616e5965b6c413cc9295fee39e2f39e0485149cb96595b9574ea62b8a";
+      sha256 = "b518df76cc79d899f692959d4ee5ae14bdb8dd862ec25c035ac3156bdba50e3b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/ro/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/ro/firefox-162.0.2.tar.xz";
       locale = "ro";
       arch = "linux-x86_64";
-      sha256 = "259e4cc50b9b14341d07898ffdfd73b03650c63fd38a659ad3fbc8524fb3b343";
+      sha256 = "2276e0f7655b2e3224a1ebd10f678287deff2d03c5bbbb3944d66d033faef320";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/ru/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/ru/firefox-162.0.2.tar.xz";
       locale = "ru";
       arch = "linux-x86_64";
-      sha256 = "5dfd183ba545c7d875039866dd9ac66252c0bea3c31d7163504fcb2228690520";
+      sha256 = "e5729d5ced6e931f7c3a9d3cb0918573c649acf23118e8c126e5fc8cbf15781e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/sat/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/sat/firefox-162.0.2.tar.xz";
       locale = "sat";
       arch = "linux-x86_64";
-      sha256 = "d66903127b0b42b95d98b1e702779a4e7f912067560f6e6ab534feb6b734446e";
+      sha256 = "12f418ff725248d89b00856bf1bea56ef92e0d5feb6ee9dfa78f5c1f0d71fa89";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/sc/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/sc/firefox-162.0.2.tar.xz";
       locale = "sc";
       arch = "linux-x86_64";
-      sha256 = "c548ab9feb6c73568ad5abda722c4f71d5348f770baa7db0b9932141d529f99c";
+      sha256 = "cbfba773d3f3c87ad4eadfd4acdba9b1a2390030460bda1064a00f6215f43310";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/sco/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/sco/firefox-162.0.2.tar.xz";
       locale = "sco";
       arch = "linux-x86_64";
-      sha256 = "cf176630a67a4d123a3e2fbb92901b3c5a819851c1d6ed2c9f67ec398f9a8e73";
+      sha256 = "db3b189becf9427e3bc2dd0ef27272b24c5e12db2d51b239b3ac8ff328ff0556";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/si/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/si/firefox-162.0.2.tar.xz";
       locale = "si";
       arch = "linux-x86_64";
-      sha256 = "31e8a964e6e985fbfecc490dbec03f5d0e8028da820a49152d659323d07980e8";
+      sha256 = "04c593335778b24ef252caa99c3d038bf51e05d8cd2ce06db458783ae65ee6b6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/sk/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/sk/firefox-162.0.2.tar.xz";
       locale = "sk";
       arch = "linux-x86_64";
-      sha256 = "612daf3e730e57642b802d5c7d97631a324c2021e57eb6d34a0e93286aa3cbe1";
+      sha256 = "6884668e495a1846195e1d16120a5981e2becefe09c2c7694dd29c389328598c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/skr/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/skr/firefox-162.0.2.tar.xz";
       locale = "skr";
       arch = "linux-x86_64";
-      sha256 = "44d27b4cbfb85702142e792e777b632173e3e6d65f7af1e852cddc6811057519";
+      sha256 = "8ffdce1d8556a7378e05460d7feb1a609badaa136b55b81863c376553b3170fb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/sl/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/sl/firefox-162.0.2.tar.xz";
       locale = "sl";
       arch = "linux-x86_64";
-      sha256 = "e3b1c0735debeecfddceb4b8c6a8de265d83c1a7f28e14559ef3550e2d1956fe";
+      sha256 = "b5f7cb8a44c68513502d5b6258d9a9b3b460011ad61aa54bbd5ab3233368abcd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/son/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/son/firefox-162.0.2.tar.xz";
       locale = "son";
       arch = "linux-x86_64";
-      sha256 = "d20966058456b631b6467993cafb1b17367f8e859c4020686526665aacb7e0f1";
+      sha256 = "aa8843b964c1282772985cdd799e8ea3079c3d05828dcfbf377da4ac01a41ae2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/sq/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/sq/firefox-162.0.2.tar.xz";
       locale = "sq";
       arch = "linux-x86_64";
-      sha256 = "a0f7d7ef46a93cf7a3497ac5accafe4f4f9ccf2360d1d451cb2b9899448814c4";
+      sha256 = "5b46805676283da81fdda5e38e37b39087d0b6082c00bbac1acadac0e7ae8101";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/sr/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/sr/firefox-162.0.2.tar.xz";
       locale = "sr";
       arch = "linux-x86_64";
-      sha256 = "e65db008da02dae3ea60a2a301f9988c51c3fe7d7ccd963031faf49319fd139a";
+      sha256 = "6a3aab85c60d9d6b31aae919cef0dd9c2b23e9b290e3fdab7ec67f85c0c0b039";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/sv-SE/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/sv-SE/firefox-162.0.2.tar.xz";
       locale = "sv-SE";
       arch = "linux-x86_64";
-      sha256 = "10f5050f720a8273f1fe14126fd8f135b430b3db3192c7b6394004f0f9b9334b";
+      sha256 = "08d0074e598ab34954b1d68e642a8b5ca6b3515f217e86b2698b00801ba84282";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/szl/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/szl/firefox-162.0.2.tar.xz";
       locale = "szl";
       arch = "linux-x86_64";
-      sha256 = "f30185f5aa4d5919d2457a698faf5ff69bb761812c3ee08eeeab6317c5911189";
+      sha256 = "2a849daa4b3fa9d26e470c25c034e158bd33475ed56655219bbc1671a96d1909";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/ta/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/ta/firefox-162.0.2.tar.xz";
       locale = "ta";
       arch = "linux-x86_64";
-      sha256 = "a6f5c6caa03daea8d3d4aa7feaf5c48c184b3e341314c73a19f30261cc08c23d";
+      sha256 = "16851a1731db8ad7a786cf94df06db9929c2a0149ed21d35e589ce87d6fde9c8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/te/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/te/firefox-162.0.2.tar.xz";
       locale = "te";
       arch = "linux-x86_64";
-      sha256 = "9bba2d1e1e254eb858c719d6fb5906141619df2c885b92b3e8add518f98441c3";
+      sha256 = "0fea11322ccdd71a1003e9b0fed604ffb22e3e5de58e52939b4552c48e87595c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/tg/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/tg/firefox-162.0.2.tar.xz";
       locale = "tg";
       arch = "linux-x86_64";
-      sha256 = "983ca5e2553d5d87b44a92e2a8deb186bdbc6dc29f41592361cc7eab81e04291";
+      sha256 = "ab32c05e635c3a0202b2c7d3f9932a8bd48441d011a5aed6948c78d05ffb480c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/th/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/th/firefox-162.0.2.tar.xz";
       locale = "th";
       arch = "linux-x86_64";
-      sha256 = "ea515498bb3e9546ee3e595c6e195dd61ad1916f5bef228b8e062a3aadd5319c";
+      sha256 = "c120a1beb4ae3a77af3c3075f89cdf1b1d5cc5b515222c20acb9e45877fae378";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/tl/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/tl/firefox-162.0.2.tar.xz";
       locale = "tl";
       arch = "linux-x86_64";
-      sha256 = "2e1d22682c05be8870168a4ace34bf52e4e9a928684d92af908fec8b2cb307f6";
+      sha256 = "02b377e57831fe2ae144c60f2ac670c099700205b6ab9f013039e176ea51354e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/tr/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/tr/firefox-162.0.2.tar.xz";
       locale = "tr";
       arch = "linux-x86_64";
-      sha256 = "2b7122cb6a6bc9f86877f87a0ce3dc28285823dc09c30f51f9accac4bd18dad8";
+      sha256 = "c52815e97f45efa6cf34c9fa5d6cff67d6b4be17bec5114d1d1369d0fa2c9b62";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/trs/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/trs/firefox-162.0.2.tar.xz";
       locale = "trs";
       arch = "linux-x86_64";
-      sha256 = "bf86c546428cc9bc0387faf24d372feb7c4066d78a667dc4a22243467391bcdc";
+      sha256 = "592aa3146797dec10f4b1b48df6da491574d2e82512edb4076a4364dc22453f3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/uk/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/uk/firefox-162.0.2.tar.xz";
       locale = "uk";
       arch = "linux-x86_64";
-      sha256 = "495cd35866ca65c487e3b92434942718d109b5b87aaf1c3f158d36f9a68f1880";
+      sha256 = "1d7997db3209d8d2d1ac7e345b8a3a2b3eb8d40b73927b05f013865087f2b8ab";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/ur/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/ur/firefox-162.0.2.tar.xz";
       locale = "ur";
       arch = "linux-x86_64";
-      sha256 = "32cb73ff45ccaff8471bf58b6c2be9e8b0689cd36fa1a55fa57cbb883853a81d";
+      sha256 = "024ecec9f093adcfe4c0a1c05b122ca242a36bf2ad8d74d1ed2b750382774605";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/uz/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/uz/firefox-162.0.2.tar.xz";
       locale = "uz";
       arch = "linux-x86_64";
-      sha256 = "7d1a6c5088a5a6a4b2e99426db3807f021b843ca60550f976f19a8024df3c274";
+      sha256 = "595f4b361ff06f35d1fee63ccb987ced31ac158771ab03a46bdaadd3e1539f11";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/vi/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/vi/firefox-162.0.2.tar.xz";
       locale = "vi";
       arch = "linux-x86_64";
-      sha256 = "6b57d39983b932848d910bbbd8c6425f4e5c64bff522569347ef74fe2b194a00";
+      sha256 = "26a8e4fd7979c96ad82f4d7c060a0dd4d668174ee4fb7707ad2f174d95306d81";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/xh/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/xh/firefox-162.0.2.tar.xz";
       locale = "xh";
       arch = "linux-x86_64";
-      sha256 = "5832ed4d11ff7ad4b4741c1e0db3279f35dc9dc406b8c269404db7f3ac4e3ae2";
+      sha256 = "ee190dca9a48a8444928c767e5bdec60fb8da13f4239e359c791ab0c4e54f3b2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/zh-CN/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/zh-CN/firefox-162.0.2.tar.xz";
       locale = "zh-CN";
       arch = "linux-x86_64";
-      sha256 = "98e18522d5cd2c7f20e7eee8eeb007fb2ab981dedbf7ad2d3cefad0b783f63b4";
+      sha256 = "3fec95e7341150ac9056c2e84952fef9aaaf1af0cce50cda441cb43704cbec46";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-x86_64/zh-TW/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-x86_64/zh-TW/firefox-162.0.2.tar.xz";
       locale = "zh-TW";
       arch = "linux-x86_64";
-      sha256 = "6f3757f858a14c65166ccd1f1748b5db8639d8c65c035e98a49a8e8683c07cb1";
+      sha256 = "61b1798e90af5945846bc824ad9c4c4d0dd0d3f5e4df881c164a644a08e8ad95";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/ach/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/ach/firefox-162.0.2.tar.xz";
       locale = "ach";
       arch = "linux-aarch64";
-      sha256 = "b5c49a282c242b6ba072d3ffaf659cd85016fc3fcc0d6e8b5c53709093215a41";
+      sha256 = "1d0049d6c68bbb7e95310c54b948354308f6ba74780e70e4687e795d809cfa83";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/af/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/af/firefox-162.0.2.tar.xz";
       locale = "af";
       arch = "linux-aarch64";
-      sha256 = "92299ad1b99db397f046bd9ce1c0b16cf2e37eebd05e5b8ab582a2377cc7d8da";
+      sha256 = "26e9e797fec161ffce9af2cb5f1c36e704266580e5c3af02ca687d1a4d314392";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/an/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/an/firefox-162.0.2.tar.xz";
       locale = "an";
       arch = "linux-aarch64";
-      sha256 = "6b95c8790bfa7b95a702b201b5edb9b0d42887d47a22e8e34b03b0a027a5885d";
+      sha256 = "aa2cadaa7e5319d617d3b83b5f64f5e1b1be1fb8d9f6ed8e8dc8a1c1c736559c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/ar/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/ar/firefox-162.0.2.tar.xz";
       locale = "ar";
       arch = "linux-aarch64";
-      sha256 = "1b0ddfe28e40c81a33720d330ada73aa2e1801f78a93df84f0b5178d898d4a07";
+      sha256 = "392dee8db35ee17338ab4ca76ecc98bbf1ab934442b690f72e6ef686bcf304d5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/ast/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/ast/firefox-162.0.2.tar.xz";
       locale = "ast";
       arch = "linux-aarch64";
-      sha256 = "8efa8b5fbc5601849935005a2c3321bc5b1805728c4378dacb0664588cbfbf61";
+      sha256 = "47f46de147ecd06948ff53721e35b2be2c7b57e7124dd644e02c091613b4dfb6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/az/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/az/firefox-162.0.2.tar.xz";
       locale = "az";
       arch = "linux-aarch64";
-      sha256 = "b8bd44a9d0bc7fdd52d38666c9acebd4426a2b763b57c45c47a75ba5a1685019";
+      sha256 = "999c056295cc42deaa745de702050b26afa82ec3933600fe09e7e2498ba3f036";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/be/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/be/firefox-162.0.2.tar.xz";
       locale = "be";
       arch = "linux-aarch64";
-      sha256 = "c61dc920e07da007f3fb8973656cf170a8db5c50bf6da4a227d06dcbba2eb964";
+      sha256 = "246f5d512e86a12f9d9b809a1195e2dd15357a9dc5a032e242f9740d5aa6e24b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/bg/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/bg/firefox-162.0.2.tar.xz";
       locale = "bg";
       arch = "linux-aarch64";
-      sha256 = "036b16b6d0bea879a3af4cf478bb7c2ddc6871275cc83e8ff7e945b0a50a0494";
+      sha256 = "25a07e5d7d628d78c5ef3040e41a5c65a5e3cf79d492da99d959bcdbb1cb4fca";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/bn/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/bn/firefox-162.0.2.tar.xz";
       locale = "bn";
       arch = "linux-aarch64";
-      sha256 = "06120228adf9672c4f48c44f32110bcf8e66c9578d66a6cc3faf67f6952cb441";
+      sha256 = "75e74c173e8b05c319f84a8a5e727d99c75c5aae8126898b0969593024621272";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/br/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/br/firefox-162.0.2.tar.xz";
       locale = "br";
       arch = "linux-aarch64";
-      sha256 = "5b66654bdccd3b5ab19fcdc58dc5a134951694375d4b4360e595cb2894952199";
+      sha256 = "8fc13567922fe71b37f7f58f20ae0bac728e43eba7b2cec4b97bebce637f13dc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/bs/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/bs/firefox-162.0.2.tar.xz";
       locale = "bs";
       arch = "linux-aarch64";
-      sha256 = "8a9d33c0d9476849edeb2e1cb442dbe551a498f3aaa91a338789bbc673fd0c52";
+      sha256 = "c9946e30a25cfeff78024e885f1c245cf03f12156a384dc9f52f25f2332cf0ed";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/ca-valencia/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/ca-valencia/firefox-162.0.2.tar.xz";
       locale = "ca-valencia";
       arch = "linux-aarch64";
-      sha256 = "ac442a3a3ec9ba53cc449999f8447a1a27bbebbcb0c7b0e59fe40e10f2a95c3c";
+      sha256 = "3029ec61533d903a43dcea556a27e83c0a838d9f812f09e5a9163ed5dc493f0b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/ca/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/ca/firefox-162.0.2.tar.xz";
       locale = "ca";
       arch = "linux-aarch64";
-      sha256 = "ea96f742f3cbfe179dc1b4fcc270ac1393f581265a7eacee8f8f3033fc5c4014";
+      sha256 = "4e8ae645ebce86972421190a04c09f4069865653073aa202c0027c2e06170961";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/cak/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/cak/firefox-162.0.2.tar.xz";
       locale = "cak";
       arch = "linux-aarch64";
-      sha256 = "68f2cb4f657aabeb726b3d31e9bf1be0dc9e347425a77d00948f877cf814c5d2";
+      sha256 = "75636a0ddbe0b33a23d97a2307c6521fd1e1dec157eb318ffff94f8892c51ed0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/cs/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/cs/firefox-162.0.2.tar.xz";
       locale = "cs";
       arch = "linux-aarch64";
-      sha256 = "216377063abc2ba0e4a5b17a9acb435d4d7465e32a0185ae7105a4d2aeb2e725";
+      sha256 = "d31e85d4480509d825a0d3a60aabe62f9e7b4ef7695525732156a99ff5f1f63e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/cy/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/cy/firefox-162.0.2.tar.xz";
       locale = "cy";
       arch = "linux-aarch64";
-      sha256 = "80327573ad0319a0cb0272f97bc8265713e8301f1dad464720b8bb05bd00fb03";
+      sha256 = "5decc70f3780757679c8cf30f65317aa197f5b838cd2b1a7689be3fbc3c10000";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/da/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/da/firefox-162.0.2.tar.xz";
       locale = "da";
       arch = "linux-aarch64";
-      sha256 = "3244d5583720101f4a89ba779fbed502e8042afe0c05076982628e82a2a02aed";
+      sha256 = "9ea076996b0f55c6f7f6922a3355973f8418cab079ef963115cf45e1d633b02d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/de/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/de/firefox-162.0.2.tar.xz";
       locale = "de";
       arch = "linux-aarch64";
-      sha256 = "7c31f020491481ca098ed20d81234127d185311933f7ed90ed580fa3881f38d4";
+      sha256 = "baa16bace3e0ca1a655ef787dce1339a0905669a9688a8d53d4b4f909474c67b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/dsb/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/dsb/firefox-162.0.2.tar.xz";
       locale = "dsb";
       arch = "linux-aarch64";
-      sha256 = "d0d3d28dc18158042525b6fa19c1008170e6b5ae569936428684124631f14b19";
+      sha256 = "1ec705724a1500e5afb6187906e4b7bb66dd9a48ca659513afd13139ff38d80c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/el/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/el/firefox-162.0.2.tar.xz";
       locale = "el";
       arch = "linux-aarch64";
-      sha256 = "5497efa978c7bd3a409ba10d96e583802ba38d49c0acf333068b82c97d11db79";
+      sha256 = "e4dc9ef19ff80c9c23fd0b07c15d86a7245f760b9324a6def3818c6dd543ea40";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/en-CA/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/en-CA/firefox-162.0.2.tar.xz";
       locale = "en-CA";
       arch = "linux-aarch64";
-      sha256 = "fe224f12d88db04c82757ee806143b1717b0432ff493a96efb8364141f2809b5";
+      sha256 = "1041cf23627ac5a97fe028bf72b60f39c51f21e87bfc090c2d66d977f2fb9b14";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/en-GB/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/en-GB/firefox-162.0.2.tar.xz";
       locale = "en-GB";
       arch = "linux-aarch64";
-      sha256 = "93873257f15019cf6041d4b6f8bbc3ff1ee5b2a1d2b1996492acceb435d9dbce";
+      sha256 = "852fa1b98b60d9cc6245bd843402c71d196609192531489040b20aa33ffbcd5b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/en-US/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/en-US/firefox-162.0.2.tar.xz";
       locale = "en-US";
       arch = "linux-aarch64";
-      sha256 = "4e94ed4330ff46b6acbcd89454c65483f8403bb48cb0513d68a017ec62f3d970";
+      sha256 = "de62283e2f965c2e25a55d51e65842b96da354445abaa22417a1eceee81d5dac";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/eo/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/eo/firefox-162.0.2.tar.xz";
       locale = "eo";
       arch = "linux-aarch64";
-      sha256 = "7ea11a556ae381091e8ad78c35f96c7b264d00f91becfb24eff0c59919e4043b";
+      sha256 = "225dfa3eff9c3736e2da47b2a13cdc0a0e71e2c44aa7e86a24a9b156f0f5ee37";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/es-AR/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/es-AR/firefox-162.0.2.tar.xz";
       locale = "es-AR";
       arch = "linux-aarch64";
-      sha256 = "80f062ea7186f312017c74e86dfae2c6809e36a58107b05bca7907c1ae25c441";
+      sha256 = "896ee810834c205de4ef870b06f6f038cb439f0cad3d20bdceec1f3a63bc292d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/es-CL/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/es-CL/firefox-162.0.2.tar.xz";
       locale = "es-CL";
       arch = "linux-aarch64";
-      sha256 = "1299fa5ad49a93e2f56dc9c22a0ad0322dc32f1984dc8f0ef4bf94864a5229da";
+      sha256 = "7424204c1f3aa765174681fffa70d8e619f486bc1a5d6d8d1519ef4be838d3ce";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/es-ES/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/es-ES/firefox-162.0.2.tar.xz";
       locale = "es-ES";
       arch = "linux-aarch64";
-      sha256 = "3faac8d4f56b89544dbe25e2bbd3efaa7d93c204c424a6d4da8d3870e42c1c48";
+      sha256 = "320735593cd09f1303aa36062643783c2f934cb17143c7d0048ef258f94c14c2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/es-MX/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/es-MX/firefox-162.0.2.tar.xz";
       locale = "es-MX";
       arch = "linux-aarch64";
-      sha256 = "d0ab49b1ffb700e15e2c33f96989d0d311eb219fdd30895e6a0e4ec921c71b3c";
+      sha256 = "fdd11f34814e1c58cd0c81929bed2dd4872f75b269dfbe3ef3ebc00f81864e19";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/et/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/et/firefox-162.0.2.tar.xz";
       locale = "et";
       arch = "linux-aarch64";
-      sha256 = "a97d268c7d109be5525dea6d3c43520ffedefdc9445de24c2193ddf897bd5d2c";
+      sha256 = "a65d0b91c5ff0ff7bac1bccf7d1e2f711ecbd8987af9017913a92297b1a51982";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/eu/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/eu/firefox-162.0.2.tar.xz";
       locale = "eu";
       arch = "linux-aarch64";
-      sha256 = "2947cc27caa99fd773c1ef3812d92cb080338c132cba4d67960728bff75238f4";
+      sha256 = "a209a995b5e3e49e21949563c18755663002dbf9f2a91d7b8bd7a7628f51e209";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/fa/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/fa/firefox-162.0.2.tar.xz";
       locale = "fa";
       arch = "linux-aarch64";
-      sha256 = "71a79f1f58f3ce0b2302933c64e4788eb9388122bd3146cbbd03c0bf54c9c62e";
+      sha256 = "609bfc036f5bbd70e0f6047400d876fa48835242020c9e2307b150abc1f3e7ef";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/ff/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/ff/firefox-162.0.2.tar.xz";
       locale = "ff";
       arch = "linux-aarch64";
-      sha256 = "42b9524657534015b308dd5e9dbc4354b6a82530d6a3e1951b1b130787e95bc7";
+      sha256 = "e65c3d25c76436f2d0f3968966354fb4f6a1752fd60a9fa367aeff4493b4ecea";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/fi/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/fi/firefox-162.0.2.tar.xz";
       locale = "fi";
       arch = "linux-aarch64";
-      sha256 = "edaccc2146085f7e44c76fdae0e58a9eb56afeb99a5208f44d098317fabf1ff3";
+      sha256 = "6d9c64c530bd503a62be6244499f9031acfe0b93bad482085cb4b635711f2ea5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/fr/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/fr/firefox-162.0.2.tar.xz";
       locale = "fr";
       arch = "linux-aarch64";
-      sha256 = "02fdb0d15688977312aecf0b344631a6e0f3fd051a56f8d22e5ede7417630db2";
+      sha256 = "cdff1ce88d02806bd4b649550396bbaaa47a78738d39b5a26cce6154035c9668";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/fur/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/fur/firefox-162.0.2.tar.xz";
       locale = "fur";
       arch = "linux-aarch64";
-      sha256 = "23dee8db805d0afd72c5615c993aee6a44fcb5313ae4be5b15907077bdeb3ac7";
+      sha256 = "7b3dadcc06564b61bde9fd4c1a5aa48a22ff720c0fcd7e4d0623dd01f37ecce8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/fy-NL/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/fy-NL/firefox-162.0.2.tar.xz";
       locale = "fy-NL";
       arch = "linux-aarch64";
-      sha256 = "d3a4b03fd368150a6e8f51c1242f55ab0a30608f0a999e9c1782f98d12c71e6a";
+      sha256 = "e7dc3e16a294613280b20057cdfa8b56807cc68f21add37578b235b6a3128bfd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/ga-IE/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/ga-IE/firefox-162.0.2.tar.xz";
       locale = "ga-IE";
       arch = "linux-aarch64";
-      sha256 = "8d50d6125fae74972ab182481707841fcba58468c6e6f2a0943ccc988e54406a";
+      sha256 = "8a8bd3925d717bdc67caffbf0a9b98fdab77fa0e7317014b6d22338e5dd2fdac";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/gd/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/gd/firefox-162.0.2.tar.xz";
       locale = "gd";
       arch = "linux-aarch64";
-      sha256 = "94c9e5546e00d315a04c3a990062e52f7f2c77f1d5b8bb15300943f23f083b60";
+      sha256 = "ba4fc33b23843ef73e6ec2fd2c05d3a176f8556111861cf3230ba702e2dfe3d0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/gl/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/gl/firefox-162.0.2.tar.xz";
       locale = "gl";
       arch = "linux-aarch64";
-      sha256 = "d82314e882c67e5f2eab3c13307ee2f89690999a2091425449a6083554fa9213";
+      sha256 = "0937d79f18d95d83f3d588eb7488c1ee776d62e2717fabd81d855d63fafbd493";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/gn/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/gn/firefox-162.0.2.tar.xz";
       locale = "gn";
       arch = "linux-aarch64";
-      sha256 = "e1fb8b15e4c1ad16775865d3643cd7da5ebd0a570f1a2b8cf7aea4e904b32186";
+      sha256 = "d01e92207e591b607124d706c0bec45c9968a269bef23b371311ba6cfab53b71";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/gu-IN/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/gu-IN/firefox-162.0.2.tar.xz";
       locale = "gu-IN";
       arch = "linux-aarch64";
-      sha256 = "f08c5d5d777c36a3a89d180b8c37fd6ca7baa9c93a51ab333771ed9595648a37";
+      sha256 = "a9e832940c6026ee1bd0100e031795ad03b2e015f6c55513ecfd7f641689eddb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/he/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/he/firefox-162.0.2.tar.xz";
       locale = "he";
       arch = "linux-aarch64";
-      sha256 = "c55de4d1fae1dfc24c01bcc2f2132cbd7b387d71c1bc4ab2183fc4191d13fc0d";
+      sha256 = "6e25e5ae450f61fe84e30fccff79cd71f6fe9e8a5c46702a5a680a9d38dfee3a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/hi-IN/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/hi-IN/firefox-162.0.2.tar.xz";
       locale = "hi-IN";
       arch = "linux-aarch64";
-      sha256 = "0ec4c1688751653a6cb416eb2e97c545c5f0caaf8271f493576c8768c7f3f9fe";
+      sha256 = "213f3b7e17e81e0df19d0948dc15bbfb4866f19300fab266b67d7331cf9a3aac";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/hr/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/hr/firefox-162.0.2.tar.xz";
       locale = "hr";
       arch = "linux-aarch64";
-      sha256 = "7772c1eb4623f4150e0faa81f33d0ec6560e8452b309a0d42caf556424056541";
+      sha256 = "fcf0674ac213ae3f3daf673825ae035997a64f098983e16596d9bf2bbe7f3ac6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/hsb/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/hsb/firefox-162.0.2.tar.xz";
       locale = "hsb";
       arch = "linux-aarch64";
-      sha256 = "838b739450bc4bfd6b394a6f753a49ae590756d9dd84e2033ed51bc9ab129252";
+      sha256 = "20730b0711a9093cc2322ef348d5864c06bc3321aeeef53b22fa7787c1c6e1eb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/hu/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/hu/firefox-162.0.2.tar.xz";
       locale = "hu";
       arch = "linux-aarch64";
-      sha256 = "7765950e5bdc24708b799cdf38b48b3fe2d3cfa5b06130891806b61c5f99012c";
+      sha256 = "c34672121aac0fef53e843ed9d69613b608eea24a5cd7fb7dcae9e45221cdb85";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/hy-AM/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/hy-AM/firefox-162.0.2.tar.xz";
       locale = "hy-AM";
       arch = "linux-aarch64";
-      sha256 = "c6ebb0ca187f7d3f6430275723c9b04e9c56fce4d267930d0d361104209c9b86";
+      sha256 = "05eb6c2027da79780acc30ce7a00418c52db3321b5987135c93ee3ff2d8fdcfb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/ia/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/ia/firefox-162.0.2.tar.xz";
       locale = "ia";
       arch = "linux-aarch64";
-      sha256 = "dc681c577257c13942835bb03b82ca9d8eb21e3c3b9582a558a9047868cb6c09";
+      sha256 = "12d6881e3d62e0ac16bc5c2fcb72326b696bb03389f6e14c75b37019b45e643d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/id/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/id/firefox-162.0.2.tar.xz";
       locale = "id";
       arch = "linux-aarch64";
-      sha256 = "d1713ef1057145521c50008ecebad08a6d61576d8cae26e4e77443892de08300";
+      sha256 = "22883b225769ffe1cd417168ce79ced72aa45afffbf058b3fabcf9cf5c36b04a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/is/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/is/firefox-162.0.2.tar.xz";
       locale = "is";
       arch = "linux-aarch64";
-      sha256 = "58c1ab1bec029d85a6932d5574172a059be771296b83f8af74ffbe017b158cee";
+      sha256 = "cc195bc9224b752a19d15c1d7faf381c727db1f34d891f3e31d361f8b8babce2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/it/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/it/firefox-162.0.2.tar.xz";
       locale = "it";
       arch = "linux-aarch64";
-      sha256 = "bbf0cacc10b3d110a3624f2e76d571126979120d56f36b2df0c1b236316cd93a";
+      sha256 = "86c8c312ddeebb1763db722911cd0aef136ce6002ce598348c33d3df3ff8ff40";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/ja/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/ja/firefox-162.0.2.tar.xz";
       locale = "ja";
       arch = "linux-aarch64";
-      sha256 = "3b8da1432f6b50faefc8b32e8f321d0dfa4ec5f7b24a41d5c0233a0204ccd7c3";
+      sha256 = "15b1ff3529e02d59cd8d644549a2b13784ff01ac7b0a133601d69d7950765b1b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/ka/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/ka/firefox-162.0.2.tar.xz";
       locale = "ka";
       arch = "linux-aarch64";
-      sha256 = "2dd576bdc45037bd3522ccbdf632bab9ff300c63f2f0c5feb502559299fc3d6a";
+      sha256 = "bf7d35f4e180d33ecaf71a1959ccb57267458a4bf2a814972d95f549b7d11ff7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/kab/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/kab/firefox-162.0.2.tar.xz";
       locale = "kab";
       arch = "linux-aarch64";
-      sha256 = "80e0804ac9df8ac56c5b7355679e72f2ab587612a8c6f896f242c851d419f710";
+      sha256 = "8ca37ae364cf878c11a5c5f97c0aed9b23e512c7e17e8c4eb4bc1bd27b2c7d13";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/kk/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/kk/firefox-162.0.2.tar.xz";
       locale = "kk";
       arch = "linux-aarch64";
-      sha256 = "a40bb5163245138c6e5ead384845b75c286809d6d319a7aea3a220711fb4ee9b";
+      sha256 = "43e98346cdddbe49767b8ff7c939df0b9e1efb1526731c3341d53980af3167a5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/km/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/km/firefox-162.0.2.tar.xz";
       locale = "km";
       arch = "linux-aarch64";
-      sha256 = "6789b781c6d9377b56fdb7c05e35b7a490a242ad0200893e0a092e1566a0719d";
+      sha256 = "99a4b3e21365c30c4360ea6268a9496a99fc536e653939b6d9a63c131aba1ae2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/kn/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/kn/firefox-162.0.2.tar.xz";
       locale = "kn";
       arch = "linux-aarch64";
-      sha256 = "e2138bab01258fa5d0e06fa120d51b7e22dca79284438b6f18bd2820c6955b9e";
+      sha256 = "cfd35a9e1cb41f895c8ad11539d2ed90221779342c96b79d943c25ba640f6a08";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/ko/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/ko/firefox-162.0.2.tar.xz";
       locale = "ko";
       arch = "linux-aarch64";
-      sha256 = "4ae51f7f0fab4b5998e305d0053ac2dc4d3b9a09007914577c0171f2ff95adde";
+      sha256 = "ec01f9225605e097f69aa1133de4e1047e1916e3a520172eaca7f5206e2919e6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/lij/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/lij/firefox-162.0.2.tar.xz";
       locale = "lij";
       arch = "linux-aarch64";
-      sha256 = "cb8fe8bd67519a2ed66d5956591f1ddda44231e352a1f9d52345356b8e8854ce";
+      sha256 = "fcccd2124322ef41cfc8195d4e75baa6ba411a21a5dc8cebfbdd9d1248d7963a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/lt/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/lt/firefox-162.0.2.tar.xz";
       locale = "lt";
       arch = "linux-aarch64";
-      sha256 = "dc7e6b33f6298a09f3268159f1ba6e92ff0fc5f87be87a746394401bed35cd0d";
+      sha256 = "506135d6278c937c50defc13c2f8cc6b5769c4e2c89904c2e8c3499ada62b849";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/lv/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/lv/firefox-162.0.2.tar.xz";
       locale = "lv";
       arch = "linux-aarch64";
-      sha256 = "96a804927848f98e9ace427062e0a96770ff894d325e40c633152fb436c00c03";
+      sha256 = "cf9013daf8c891b1337e806110524c94a23200e6446e992eafaeb983bb79bc62";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/mk/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/mk/firefox-162.0.2.tar.xz";
       locale = "mk";
       arch = "linux-aarch64";
-      sha256 = "5b54f914b244654b65f84d355c2e17b9fc16b99566c40ec05c10d86678a1858a";
+      sha256 = "a066dd86350ecf7e08456d59fec9bf166cd33574903b23dfaeefa0a719034413";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/mr/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/mr/firefox-162.0.2.tar.xz";
       locale = "mr";
       arch = "linux-aarch64";
-      sha256 = "e37f13d3b43e61b8477f0dc76dd5c15d74fe67f13419ed306a06721b0a18d763";
+      sha256 = "a2be1f7213ec6cde3f7ad76ce7ae9b9c9b3159f4677e0ed1fea5d3ef0f96f07f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/ms/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/ms/firefox-162.0.2.tar.xz";
       locale = "ms";
       arch = "linux-aarch64";
-      sha256 = "0a794619fb1b3386734483b04533cb37d37782f094e239ef1fd0ecc3813cabeb";
+      sha256 = "c66fd152514b0864bf6c11c75f10c13c4cc3b27a99385a3c6537d50f56149333";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/my/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/my/firefox-162.0.2.tar.xz";
       locale = "my";
       arch = "linux-aarch64";
-      sha256 = "08e8469e297d75ed317760f14bea53ef5246bd455322a81e6c19e56e4f58a5f9";
+      sha256 = "09502ada1ddb6be9988697c730beb40322d6a7c739de6c05f62bce6fc46e43ea";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/nb-NO/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/nb-NO/firefox-162.0.2.tar.xz";
       locale = "nb-NO";
       arch = "linux-aarch64";
-      sha256 = "348ba5f1bfbcf9326aac532d438df9934b20de4a360f889c39c9d1b2526f39ce";
+      sha256 = "93eaf89349ef5d793efba81eea8ce4a6af1ef645552f9473e051d4f68a0d09e7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/ne-NP/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/ne-NP/firefox-162.0.2.tar.xz";
       locale = "ne-NP";
       arch = "linux-aarch64";
-      sha256 = "e0728604c4802a5e387dd0c2462ca618d83cd9cf7c772c6327a1ec109c1b9966";
+      sha256 = "9abfea10f41463d97e1de5060e008327152f830d5376667285308dcadae96a53";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/nl/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/nl/firefox-162.0.2.tar.xz";
       locale = "nl";
       arch = "linux-aarch64";
-      sha256 = "fb6999fa758bd03f3d5ec78d1a7719bfc0c17c04aaa27200b4388b31a6aa94b8";
+      sha256 = "ecd63edf739d6d607d599df6dac732483053a3b0d70fd75476c916fe38e30c1f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/nn-NO/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/nn-NO/firefox-162.0.2.tar.xz";
       locale = "nn-NO";
       arch = "linux-aarch64";
-      sha256 = "f584c41ba86efa617e43c4d4f5f3bf49a258eddbdf05537ee41329e3b0f4d2b6";
+      sha256 = "1a5a6c6dd9d8f2ad89b47258b33bc5cb639eb86aa0e0d9e28c702e4a2d4c8105";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/oc/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/oc/firefox-162.0.2.tar.xz";
       locale = "oc";
       arch = "linux-aarch64";
-      sha256 = "dca7dfb2489b605d6eed685c17a79aa016b133b9c26ee3a1a1edf082c047ae00";
+      sha256 = "aad680a0b527124f84bfbffe3b4c53b0d07d4de8acd311cd1c1a3167345e0770";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/pa-IN/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/pa-IN/firefox-162.0.2.tar.xz";
       locale = "pa-IN";
       arch = "linux-aarch64";
-      sha256 = "47f76e0894ca58b4e1aabb01f7de1ae3f62ee3256370be819b8e1bd6501cf338";
+      sha256 = "04ae822f6fbaa7366d5fe7aa88dc38f7af03a650119d9c9f8c1e322b73c68f06";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/pl/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/pl/firefox-162.0.2.tar.xz";
       locale = "pl";
       arch = "linux-aarch64";
-      sha256 = "4240e8c9b8c63d02ea16dccf5ebe0fc72de888de35b1b7e49e71d33725652e24";
+      sha256 = "f757e798d97e723a68e1add67b1fbd06874e8a9d691923e0c55dfa42834589dc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/pt-BR/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/pt-BR/firefox-162.0.2.tar.xz";
       locale = "pt-BR";
       arch = "linux-aarch64";
-      sha256 = "935070285e880759b964dabac43b58a62d7762bf5a54af47553d6008d7da907d";
+      sha256 = "bf07b82859d19bbca78e68bb6a8984348ba084359df2f8d2b3dbe89cee61d204";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/pt-PT/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/pt-PT/firefox-162.0.2.tar.xz";
       locale = "pt-PT";
       arch = "linux-aarch64";
-      sha256 = "fc952be98e618fb366249f7a3cb00210d839f8f3cf95515547fe5187ee891819";
+      sha256 = "09c9f5e6356917fa2cd28aaf9a2e39873af37b5145d7924fb21546f695fec0c3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/rm/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/rm/firefox-162.0.2.tar.xz";
       locale = "rm";
       arch = "linux-aarch64";
-      sha256 = "fc605a4d91fd006f89d2324ad3bf6aad5e15d92c0064acf50cee36b134908ef9";
+      sha256 = "eb8331819edf899f05a858c8dedadc0fef337cb7216b3548595cea3d471aa937";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/ro/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/ro/firefox-162.0.2.tar.xz";
       locale = "ro";
       arch = "linux-aarch64";
-      sha256 = "bf7b0a512aeb333322fda493c4a072577e8875c42cb61a4d193276223d250779";
+      sha256 = "be8d1fde488f4c8aa6a0793ae8a30d825bbc8daf4a447288666540a1cf962e9d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/ru/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/ru/firefox-162.0.2.tar.xz";
       locale = "ru";
       arch = "linux-aarch64";
-      sha256 = "808dd3def4756643fcbe244e863dc6d13c3963ac8a56facd98e46575e7e65d53";
+      sha256 = "e5370e9743bbf66a9b1b8e12696576d9a82c60aa0a622badda3164b68ceca0bf";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/sat/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/sat/firefox-162.0.2.tar.xz";
       locale = "sat";
       arch = "linux-aarch64";
-      sha256 = "31d729745934b3c05c1eb49355284ca4cf5cfb7a09c91e31000f8de1c39fde27";
+      sha256 = "4860ecf5c149c4ebc7c634084ba7e295b2e2c4bbd8ee97d326f87f1265b0e8f3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/sc/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/sc/firefox-162.0.2.tar.xz";
       locale = "sc";
       arch = "linux-aarch64";
-      sha256 = "174096f9d59b9fadeebe1f214ad5cdba4304ed96bb26d6c17a555ce4ae128d15";
+      sha256 = "8d20f1e8b2e0c3716b0384f50f79a4abdad8049906d7aca2a9b581cb826927cb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/sco/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/sco/firefox-162.0.2.tar.xz";
       locale = "sco";
       arch = "linux-aarch64";
-      sha256 = "e119e37f6647eca28f9b34db96cfc7e0233626650d16f17b11cf72cd42ce38fb";
+      sha256 = "7cee364f6265f09bfbb0ed1a5f12524909864c5f2d9a40ede0fbb653471cbe6f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/si/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/si/firefox-162.0.2.tar.xz";
       locale = "si";
       arch = "linux-aarch64";
-      sha256 = "946fb7a41150152a3dc57d7aa903527075011d3ede1461e02b4e85347f8b9c8c";
+      sha256 = "8414dd72a89b80b0a9918f078b94091d97a0930fcd1a0a8dba5b05f9158967a7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/sk/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/sk/firefox-162.0.2.tar.xz";
       locale = "sk";
       arch = "linux-aarch64";
-      sha256 = "0ec24eb8f92170dd9cbfc8cebdec194e1c04f447d5f2b6cf219493213e3553bc";
+      sha256 = "550f2e33ab562f67c2a119e8c01215e9d1475876865f84f8082e9c4bb22b6bf8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/skr/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/skr/firefox-162.0.2.tar.xz";
       locale = "skr";
       arch = "linux-aarch64";
-      sha256 = "fd641d77e57b0ccc7500fc9f74ec0ecb8731359ad9172035459c8ec206554dc3";
+      sha256 = "90e88887319530fee96766b9aadfd3cf279e47b2c2b6b766386ae209cde22da3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/sl/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/sl/firefox-162.0.2.tar.xz";
       locale = "sl";
       arch = "linux-aarch64";
-      sha256 = "a64cd77b6a4c689674480c9614aeda8ae03f8082730e7cd23d5a9edfa6c142d3";
+      sha256 = "93d086d5de54cd322e9adb785f4c8da0f95e1152877c60b4a5a7d6c1c3c781ae";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/son/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/son/firefox-162.0.2.tar.xz";
       locale = "son";
       arch = "linux-aarch64";
-      sha256 = "664845a3fdcbcb0a690ed07dd73971a2742c0e7a2af6729f0236c52b681d0b69";
+      sha256 = "3d60261cb306a4dbcfee405d152d3e774fe93281b8322ab5eaa4ff7805dc0252";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/sq/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/sq/firefox-162.0.2.tar.xz";
       locale = "sq";
       arch = "linux-aarch64";
-      sha256 = "b8962a3a882725d86b02098b0b9f2d20c56945a4efe1775060b3f24cb16b16ee";
+      sha256 = "d3c612a9a986e406ec9a737487e8477de14bc9ed1c8f7b7494df3ae56a9aa4b0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/sr/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/sr/firefox-162.0.2.tar.xz";
       locale = "sr";
       arch = "linux-aarch64";
-      sha256 = "86335a30aae692624ae92c49433ff92e41175f4a4d4f91a9081bdd9a77457684";
+      sha256 = "aff34fa51009539ce9bfd7977453b1bd231da51823f7108d5ac0b2c90a7e9f9c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/sv-SE/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/sv-SE/firefox-162.0.2.tar.xz";
       locale = "sv-SE";
       arch = "linux-aarch64";
-      sha256 = "baa94a310cc420ca7f439b68e7394ed68c79de1fe88947fc53d8e2a49e33463e";
+      sha256 = "9910f7ac3ee01432e8f2bb1461e8c4063ceb7723d5bb73ded4290d1c05edb0a4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/szl/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/szl/firefox-162.0.2.tar.xz";
       locale = "szl";
       arch = "linux-aarch64";
-      sha256 = "e1df35f9925d19d91607119ab2257962d12c95ee0a44369d98ed13f3abd344e3";
+      sha256 = "476cfc3835982b57a9ff7eb2281ce50863008080a8c167a7347bcbb067a215f2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/ta/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/ta/firefox-162.0.2.tar.xz";
       locale = "ta";
       arch = "linux-aarch64";
-      sha256 = "ad44c075653e81605fb61a24fae33ac4ef9176069a47c75ad0ae6f547626ebfe";
+      sha256 = "8a620fbc2a45cdc658a24251eb9df715287f2ccc5575373e869f3f06446d333b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/te/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/te/firefox-162.0.2.tar.xz";
       locale = "te";
       arch = "linux-aarch64";
-      sha256 = "da0af3badacdc889040980e79e243e4cba35ba5fb5a7c61f08f35dbd566e02be";
+      sha256 = "78b48056f6effb3f61770cc306e2da9119692472cfc7c728e5ecf19bddfc3aff";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/tg/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/tg/firefox-162.0.2.tar.xz";
       locale = "tg";
       arch = "linux-aarch64";
-      sha256 = "b4004653def6c89ac9ee9b69558a620c45508a525f75bc78335801c6ce619021";
+      sha256 = "8634e49260a8125a3d36c93157dfe280e219bad8d6f1c68834596995b9a6ed72";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/th/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/th/firefox-162.0.2.tar.xz";
       locale = "th";
       arch = "linux-aarch64";
-      sha256 = "53d3f0f8fe32541ebd1780d7da46566c7a39f5f622eecf1f7a249bd86b14de41";
+      sha256 = "32f91f23fb1c7748f3acb1e035acf6e3d1ec124e85533e281e4d829f6a1ec9f7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/tl/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/tl/firefox-162.0.2.tar.xz";
       locale = "tl";
       arch = "linux-aarch64";
-      sha256 = "786dee32d31d7646abf79d40c3568cb568d3730304da6bff33ba4ca3985ace3d";
+      sha256 = "81aca71b33bd818204741bc95b2c825dc3f24ede3b84a6b175fb553746440cf1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/tr/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/tr/firefox-162.0.2.tar.xz";
       locale = "tr";
       arch = "linux-aarch64";
-      sha256 = "926fca8e5bb6af79fab64b293b3825716b40611857e91319b7cb7a0121b1d484";
+      sha256 = "e84639d1d794f0bddecb993de3e1a784a5edb7bf2cf0a2329007917869e1b590";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/trs/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/trs/firefox-162.0.2.tar.xz";
       locale = "trs";
       arch = "linux-aarch64";
-      sha256 = "99ed8b91cfeb131eb9562431504ff29ab7616043bfa71c6328a8d7e3754d2008";
+      sha256 = "bec0d7ad1fbb9033b5cb56c34b728d8461e675e5fcc1dfa2d507c41b635e2aaf";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/uk/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/uk/firefox-162.0.2.tar.xz";
       locale = "uk";
       arch = "linux-aarch64";
-      sha256 = "1d9a910c87e8bda35ea5066eba5439a27ff666092a012905c882aa597fced388";
+      sha256 = "234dfc1ada6f75126b69530f354aaf4dc6c9d27460edd3e9d02eec077d3d9e47";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/ur/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/ur/firefox-162.0.2.tar.xz";
       locale = "ur";
       arch = "linux-aarch64";
-      sha256 = "58bf420ba46836bcd8811e11779b2fb3fcbf4b768ec10874f8aca718e5f0b585";
+      sha256 = "4a656f24e4bb76ac69ff091100d60ddd5c827e3a089bc4cf060ba9e6bf53abde";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/uz/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/uz/firefox-162.0.2.tar.xz";
       locale = "uz";
       arch = "linux-aarch64";
-      sha256 = "ddcfe605d4fb129de779e7baa3dc7e01cc148420e79d4463576e4bfdefccb97f";
+      sha256 = "a21a81cb21e476817baf7f0375220b04a653e61b1aaa930808e700a0bb5e9146";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/vi/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/vi/firefox-162.0.2.tar.xz";
       locale = "vi";
       arch = "linux-aarch64";
-      sha256 = "93ad2ac9463594e1988125f0260b005b572c98a2a27b9ce78f8c7809ebe9380e";
+      sha256 = "46b1f1b496c470506092b6fe53065d6340574c6a0c7d057b06e9f6977f23b0e0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/xh/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/xh/firefox-162.0.2.tar.xz";
       locale = "xh";
       arch = "linux-aarch64";
-      sha256 = "4ae79bf2bbdaf66bb7a409d14ea014e64dd5d7b4e0210a6bf3785e5d813603c5";
+      sha256 = "796bda7d2c3d5095330ff115926a3a5f2a5c63840d7063d4f05a21331196d098";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/zh-CN/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/zh-CN/firefox-162.0.2.tar.xz";
       locale = "zh-CN";
       arch = "linux-aarch64";
-      sha256 = "df26ced46472617db20c113a1443184825fbb5c4bd6db7a1a23f45b51d1699da";
+      sha256 = "d53a45e910a7acc749e3c74dded755d9091e590cbf981d9c53ce65565d8c6527";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/linux-aarch64/zh-TW/firefox-162.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/linux-aarch64/zh-TW/firefox-162.0.2.tar.xz";
       locale = "zh-TW";
       arch = "linux-aarch64";
-      sha256 = "1ee0511b910840581189e16d0417e94e7c53b1d58602c63b093916840d466bbb";
+      sha256 = "575a1103833f5bfff094559e621730e91c063ca478ea6c567ed62d921ebc6ff9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/ach/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/ach/Firefox%20162.0.2.dmg";
       locale = "ach";
       arch = "mac";
-      sha256 = "872e24e3142403db8aa2bd6c2dd0dfa21ed0eec4c2fef052a989bcbf2450c143";
+      sha256 = "a4175e1adef22b32f2a0865d9ab57f147f620c0b4ce1efadfef89af7fa807797";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/af/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/af/Firefox%20162.0.2.dmg";
       locale = "af";
       arch = "mac";
-      sha256 = "68cdc2261bbae85eec49c3e56c5d538ab008eb205c299804bcf9c2d4d9f78e2c";
+      sha256 = "15d0a5e83b891fa8d3fff326ffd9d595fd645f3c870ed48b9ccdbba531594f81";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/an/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/an/Firefox%20162.0.2.dmg";
       locale = "an";
       arch = "mac";
-      sha256 = "4722f9d667a52757be5072af2a3c77635fb2e686adae4cb12537af43bf8e9e47";
+      sha256 = "cd417d1298fe4265b11e678c9edf1040ed0c632bfe40efb17b5a5e18ffe5e35d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/ar/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/ar/Firefox%20162.0.2.dmg";
       locale = "ar";
       arch = "mac";
-      sha256 = "7ee817d129f7e1e43f65ef0e44ef0a2c302c9c3490052daee29ff3e4bf9bddfc";
+      sha256 = "642bebc70d27098398130ee69c135ffab95b223c181b90e3dc597319ce835ab5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/ast/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/ast/Firefox%20162.0.2.dmg";
       locale = "ast";
       arch = "mac";
-      sha256 = "8c3a98794c3bf1c8565a9cf3b2f26f9dfc0bff3e472209d4bf567ad0e482152c";
+      sha256 = "d0cb215eb143df31ca344e10812e62572b354d3885579b0ccd751be1daaa63a1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/az/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/az/Firefox%20162.0.2.dmg";
       locale = "az";
       arch = "mac";
-      sha256 = "e153328f1e0558868c335f98c095bb41188a2937af8eebc511b7b73620317552";
+      sha256 = "a039ef583f8413dfc8fc6f08f5eefec7cd1b06e09ecddc858b5a929da8f1aa03";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/be/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/be/Firefox%20162.0.2.dmg";
       locale = "be";
       arch = "mac";
-      sha256 = "8dd0cc7416455ea0f067bdc88173579d8c013bc9b239672210c56fe3c141acad";
+      sha256 = "8fb5657c53e7724121df25d7780ced1be4c8b58143a81f1fbbc6e0f4ace61d3e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/bg/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/bg/Firefox%20162.0.2.dmg";
       locale = "bg";
       arch = "mac";
-      sha256 = "c9a20ac9488e956ace055bf059c891f396441377820620d204dffa44394b4b39";
+      sha256 = "85028afe86f84d138e5e8782a17361a80afae5b9673b566689e3356040280fd8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/bn/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/bn/Firefox%20162.0.2.dmg";
       locale = "bn";
       arch = "mac";
-      sha256 = "56c1daf29885cc48ce41a1ec6de71794ad805497615031cbb518194457251768";
+      sha256 = "256f8c98d051c31b3777f5f30cc2e314dc99dabb674ce7959c68509abacba046";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/br/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/br/Firefox%20162.0.2.dmg";
       locale = "br";
       arch = "mac";
-      sha256 = "e39a58fa0344a1adb1fdaf1de1924d712165cede8aa26aa85ae1c8cb5b1328ff";
+      sha256 = "6fbfba0afb07dbb3e444b4fc79e227f582ada47a099905e04099f6c52bf37a97";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/bs/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/bs/Firefox%20162.0.2.dmg";
       locale = "bs";
       arch = "mac";
-      sha256 = "aa9a45be81e06d48f5231cb772dcbc6defa8e02197fff807ab818000652f2e0b";
+      sha256 = "e792534f508167980049dcc161ade3f1fc5047792b10488beb7e6092ae536f02";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/ca-valencia/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/ca-valencia/Firefox%20162.0.2.dmg";
       locale = "ca-valencia";
       arch = "mac";
-      sha256 = "3f89ce3a3f3d8e192983a081045677fbedf2967f2b0cbeafed8b1060ceef352f";
+      sha256 = "a7bf4d63debfc23ab8c6fd9fd65e706fc3d8263c41093568c4743ed94ddb46b4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/ca/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/ca/Firefox%20162.0.2.dmg";
       locale = "ca";
       arch = "mac";
-      sha256 = "621cdbcb3284c1cce0f1045a884bdcd54ac6d8a0c469b181d895a0e4176a2f21";
+      sha256 = "dd1b391e592c6d8e9760b02d894d8d3cde7ecce23d619601ca81b7e45f2b285a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/cak/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/cak/Firefox%20162.0.2.dmg";
       locale = "cak";
       arch = "mac";
-      sha256 = "613436d83cb5b4a1e689daa47566b3108c630e1fec8e0ccaa1173cc848a7d183";
+      sha256 = "e6352dce9a19964031bc996bc057e096785777ec7aa35984de95de02cbc4b57f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/cs/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/cs/Firefox%20162.0.2.dmg";
       locale = "cs";
       arch = "mac";
-      sha256 = "ef0bea08f2e01c96c493b4b54efbc40678740cdd682423f9dced5d6d1a1a7e58";
+      sha256 = "81c4fbbe457b2155beff954c1617fa337f073e075b26411b0bc782bdbefd450e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/cy/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/cy/Firefox%20162.0.2.dmg";
       locale = "cy";
       arch = "mac";
-      sha256 = "ee7df0be39ff868fd03418debe4267da944f86e9a16bb0b91299ad60b1fd741a";
+      sha256 = "a45336d39f52db2028db09e7a76da465aebbc98a9f74f216fabd49bfb112a80a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/da/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/da/Firefox%20162.0.2.dmg";
       locale = "da";
       arch = "mac";
-      sha256 = "ab8d2d2b0d60099cd7c6913bbfcb2ef9cf4a2198cd83445961eab3350388d625";
+      sha256 = "8e1aacdaf57a51d58823275ab221cb2db5c13fdb3be1fdba0fd6e2c8659f3c2f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/de/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/de/Firefox%20162.0.2.dmg";
       locale = "de";
       arch = "mac";
-      sha256 = "cafc24fd186a9637221478c1157a67e31e183f4d6c4b82e99c5584f01a745446";
+      sha256 = "dd0d2ce3505f8b7a603dc8ff6318b9cf22186659a3a7e3756b9df61795c944e0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/dsb/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/dsb/Firefox%20162.0.2.dmg";
       locale = "dsb";
       arch = "mac";
-      sha256 = "053aef47472143258310d17fb029698b9f32ee716903e05f825be92fed2a86bb";
+      sha256 = "64a91d59439cbe051b80c72b7612b36c74301c09dab9faede16f58dc220972d5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/el/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/el/Firefox%20162.0.2.dmg";
       locale = "el";
       arch = "mac";
-      sha256 = "faf8697b3b37e89d3a3bdf62ee3441f832ef91d95ecdded345b6a9a3f0fd21eb";
+      sha256 = "8b4b5c28ab25a791012e411d5b9a13f0841fd4e4574d24fce2a08719c0d1142c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/en-CA/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/en-CA/Firefox%20162.0.2.dmg";
       locale = "en-CA";
       arch = "mac";
-      sha256 = "6c7e0ca5624609035daee6ba2d8ec85d85df6252b59e1e8817cd577bfae31229";
+      sha256 = "88b6234ee618ec512f88819da0ce6560630e9590848fb29e43476d2ac6549961";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/en-GB/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/en-GB/Firefox%20162.0.2.dmg";
       locale = "en-GB";
       arch = "mac";
-      sha256 = "7782e32a4bf82fb3dd5d5452ac464b2d94d8576735508677debe42522973faa5";
+      sha256 = "dee0af304d7ff6f7145db5d04f6e05b180f8ead0f76331954a9679d168f99fa0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/en-US/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/en-US/Firefox%20162.0.2.dmg";
       locale = "en-US";
       arch = "mac";
-      sha256 = "f992f44077efb801d011b7930d8767683281653d1b7ca8c17c0e8251c2b65835";
+      sha256 = "ee89a010cdb8febbc9883fa48b690f5c301971a0ea40050920242a50bacb62e6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/eo/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/eo/Firefox%20162.0.2.dmg";
       locale = "eo";
       arch = "mac";
-      sha256 = "655797d43c58f6b7b8952e101b5eaf2f1d72d25f2c5baa77a2ee33c2d14b3f1c";
+      sha256 = "ea286bc9823fe62323a83d20908aa40866fcba187f7b0a39ffc9e6308eb623b4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/es-AR/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/es-AR/Firefox%20162.0.2.dmg";
       locale = "es-AR";
       arch = "mac";
-      sha256 = "a08c8dd655b43ed185f922d7bcd763def3eecc6bba19f1e15ce3df841cf7b15e";
+      sha256 = "a4269cd1a14808772f31a7ff879018867ee0daf6f9ed6711e796cb10279c28b4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/es-CL/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/es-CL/Firefox%20162.0.2.dmg";
       locale = "es-CL";
       arch = "mac";
-      sha256 = "9d3b76f8d3522a27c933a942a89a2107f4536bf5f650d922384fd74ef4928114";
+      sha256 = "f7032286f18e97c5fd21d6365dc5a57d92dab07c6182311c54023909ca5d133f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/es-ES/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/es-ES/Firefox%20162.0.2.dmg";
       locale = "es-ES";
       arch = "mac";
-      sha256 = "635ba28b1eb909910dea1c797122dcabd997dd8a5371ddf6f55cd94672b1198b";
+      sha256 = "1319538a06cc3459d1656750e3e0572307d67cc24a29ce3119a5af1c93726590";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/es-MX/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/es-MX/Firefox%20162.0.2.dmg";
       locale = "es-MX";
       arch = "mac";
-      sha256 = "8e148fa83410d2c9d9fd0c9d713aca05ef3e0facca5ddb3fba59b21620c0032f";
+      sha256 = "84d3f8a1ccf7fbd535eb772e5eea780be0e068ae91a19dcfa4efaef86aeef2c6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/et/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/et/Firefox%20162.0.2.dmg";
       locale = "et";
       arch = "mac";
-      sha256 = "13798bf8c9e3b7dd366d4e6e9650b8571e397d5d63e57c721ff62a01eafa9df1";
+      sha256 = "b38d1fb7ec3fca462d9fe389be4a78be5cdef4814fda51129a517941caed6cd6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/eu/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/eu/Firefox%20162.0.2.dmg";
       locale = "eu";
       arch = "mac";
-      sha256 = "85902d2b84c39cc25bd984012603ca2d0d6dd0f1613dbd7949281224ed6ed59c";
+      sha256 = "2557c16310a3acc958864a501fc1936a6cf94c1b95ddccc973d462f58e3ae7e2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/fa/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/fa/Firefox%20162.0.2.dmg";
       locale = "fa";
       arch = "mac";
-      sha256 = "4491fdd768792689497bfdafc6cf4806011298b72c2105f33de7608fd9f6fdb7";
+      sha256 = "b42624f3f72094ec82023f43c5980210be57bb7e1668c247c9e2d9895328bd9f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/ff/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/ff/Firefox%20162.0.2.dmg";
       locale = "ff";
       arch = "mac";
-      sha256 = "c41e053f28cfff6eab67e8a9bee1e2f804caab1631020726127bdb83e841d4d9";
+      sha256 = "28437113cd3946aecfff262326d924a4564624161fd25a98c06faadfe1523d8b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/fi/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/fi/Firefox%20162.0.2.dmg";
       locale = "fi";
       arch = "mac";
-      sha256 = "42efa6126ac2bf7881bc15166adf1e1c3a62947d5962f11d029e10b92d31771f";
+      sha256 = "eab2687cd275a271f95e19394a4e6efc5363cddd24a2fe848a3e81810e8c887e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/fr/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/fr/Firefox%20162.0.2.dmg";
       locale = "fr";
       arch = "mac";
-      sha256 = "e773b137f8e5f368454c2d13018a1a9b48fc5ae14215ee618e5801ce330ee2f8";
+      sha256 = "6cc1f53ecacadc363be46ef48cb409f49ed51a7b4ff9a715c257e3c000cbecdf";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/fur/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/fur/Firefox%20162.0.2.dmg";
       locale = "fur";
       arch = "mac";
-      sha256 = "19773e311c73f810037faf40e5e3de404c42d3d8657a2bef20ba1b1a1121a3eb";
+      sha256 = "73fb7666d52cd77e38d6d85667eb1b1d51b0992dac2e2b0816bfd7f22891ecd0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/fy-NL/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/fy-NL/Firefox%20162.0.2.dmg";
       locale = "fy-NL";
       arch = "mac";
-      sha256 = "a258617dc51cce42b2a72a4401fde77152f43b2e9b2db8c1987204ba12287431";
+      sha256 = "a79c5ac8222983ae4141de42e5aed0a72f5150c0ad1b51c8a08e729eab10aa49";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/ga-IE/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/ga-IE/Firefox%20162.0.2.dmg";
       locale = "ga-IE";
       arch = "mac";
-      sha256 = "f09e1fc126ed612a65761cb838a2925f048181c0b388633050de5ca3a035bd9d";
+      sha256 = "474ede1d6ddc46c64116da14624c1fe235a321e38171f61890f616d276ea1221";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/gd/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/gd/Firefox%20162.0.2.dmg";
       locale = "gd";
       arch = "mac";
-      sha256 = "d9233ae334635e8a0dd866bd8ea35e120843c6ac706a91b3c9700f816c1e63ce";
+      sha256 = "ce2f59281a8150a17403c6cdc35db239cacb3913c949166d9f817768b762feec";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/gl/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/gl/Firefox%20162.0.2.dmg";
       locale = "gl";
       arch = "mac";
-      sha256 = "a33de3ea7aea8e0e9d002dedbea0c6181bfaf54961a57123847f3c8628aee85d";
+      sha256 = "e2325697ea703b24efc87e0bf000dd48cdd73c3de4f89c38141c305eabf89c71";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/gn/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/gn/Firefox%20162.0.2.dmg";
       locale = "gn";
       arch = "mac";
-      sha256 = "e5133f6b3cee69df92497a3af00d638ca157a6915e1e5081e43947ca93a60279";
+      sha256 = "ed563f0aa96d3433cebc2c2b27b9692609301b800ed333511b7bca4b22af76e5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/gu-IN/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/gu-IN/Firefox%20162.0.2.dmg";
       locale = "gu-IN";
       arch = "mac";
-      sha256 = "368f9ef4871328b3d24c49f31f803785c1907f44152987d34b02711875bb4e04";
+      sha256 = "8fae9622b0784a06b7951af25288e58366476a300a1764b1acaa5476b22c85ca";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/he/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/he/Firefox%20162.0.2.dmg";
       locale = "he";
       arch = "mac";
-      sha256 = "e4f441ab1500b7f8d5e3d1df99a60c0501e9a9e9d531a807c346c99660d74286";
+      sha256 = "19e4d954ff2caf79f0d2a47dfec5f2ed0fc3abf81a9ccffe213e188697561d41";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/hi-IN/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/hi-IN/Firefox%20162.0.2.dmg";
       locale = "hi-IN";
       arch = "mac";
-      sha256 = "247c5f6b8ab8ace820f838516110659f1eae4495dc65d44303ab6dffeafc8a5f";
+      sha256 = "557b54251f29a0d71d8061848d0707b94ea70816cb13bbad116d377a12b8724e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/hr/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/hr/Firefox%20162.0.2.dmg";
       locale = "hr";
       arch = "mac";
-      sha256 = "7bb74c32e08bc757563536ef7a8e49011fe7b4f73e5d2a50c52429737a79c4b1";
+      sha256 = "ebfcc25c9c6ffc415e7226ebb8b3dd22b923e9f3ff6c75ce8d15a94453589c59";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/hsb/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/hsb/Firefox%20162.0.2.dmg";
       locale = "hsb";
       arch = "mac";
-      sha256 = "35ab20b6fcff0b0f5c8756cb9212ed2c28b397f609f6793937751099a49f4827";
+      sha256 = "bd9230865e65bf36259742898fe17abe6746aeda24de3f1b081d033998791c22";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/hu/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/hu/Firefox%20162.0.2.dmg";
       locale = "hu";
       arch = "mac";
-      sha256 = "7b432df866dc0325e05bb4810418890f446c04acb2bb985258f8098fe01e341d";
+      sha256 = "d4e5e595213220a9e2783a8d99444ff3175755de2950b4180665abc0fa86b117";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/hy-AM/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/hy-AM/Firefox%20162.0.2.dmg";
       locale = "hy-AM";
       arch = "mac";
-      sha256 = "308dfbc22fa315c2dbaa5d727b4807a608674879c23b5a4d367c10396219f50b";
+      sha256 = "a614f3de63cbc985a2b8691be6216154ecfa40b4a833ebcd3a7c0adf989d8067";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/ia/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/ia/Firefox%20162.0.2.dmg";
       locale = "ia";
       arch = "mac";
-      sha256 = "90685d0cae631a577016781ca39b56501ab0b49e3b87093b245bc3f3df389192";
+      sha256 = "463e765cefae81bf248732907de6d2a92f8627470fcf1a40a13468071b46d828";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/id/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/id/Firefox%20162.0.2.dmg";
       locale = "id";
       arch = "mac";
-      sha256 = "28cf8a050c4952f72d5c3484b1587511d72ec5a094c9063b640841a38136ea90";
+      sha256 = "6cb82d85f3b1be281bf4fb97e1ae75296c77bca92a3aa4dce6f877afcd4c2e4a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/is/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/is/Firefox%20162.0.2.dmg";
       locale = "is";
       arch = "mac";
-      sha256 = "ead880821d7b3a0c2712d09d6636ca6c5a2a0499cef74fc5b646e7c83136c453";
+      sha256 = "b2d5415b1f8e6d52a0f7b22f0e4290682be7d096371e73e1203963fb5c213314";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/it/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/it/Firefox%20162.0.2.dmg";
       locale = "it";
       arch = "mac";
-      sha256 = "1c0943e96157928612c08dda4e92404d4b87547ed913f822aa14c207f85cd675";
+      sha256 = "7a85d66b734944b1bf816107ab6bd0df31d3ec2d94f858dafb7830677e3e3f46";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/ja-JP-mac/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/ja-JP-mac/Firefox%20162.0.2.dmg";
       locale = "ja-JP-mac";
       arch = "mac";
-      sha256 = "4f3b45b6f5e984bd66907c8d2730e9d1df3b057e73962b07e565c6120ecf9d7e";
+      sha256 = "db19b79feb250d54a6cbadc3094b1021a37346b9ecbc00398194427478c7c864";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/ka/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/ka/Firefox%20162.0.2.dmg";
       locale = "ka";
       arch = "mac";
-      sha256 = "916d801c8a54349ec57610f922154ff2d5d5070f863162f96d17e6152188f795";
+      sha256 = "b8cdce2606623891ad28820d6710ae36bfd040d2fdd53b540c60f4907e5f626d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/kab/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/kab/Firefox%20162.0.2.dmg";
       locale = "kab";
       arch = "mac";
-      sha256 = "0280ba625f57020c28074db5a6c434a6c51b697a1782fc7b64cc911a5c6df9a2";
+      sha256 = "eb090f276a1fcd48c613e4a399958c47cf024307d39c3a75cf091b9976df7204";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/kk/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/kk/Firefox%20162.0.2.dmg";
       locale = "kk";
       arch = "mac";
-      sha256 = "7d8f35a01c51c7f2d7d0bb97093d26c721a5b92ec22b694ab94710b37a9d178c";
+      sha256 = "2979faea66852e147ad3659387cd44a026603a7ed6c1fbd85da89f8311fb349c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/km/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/km/Firefox%20162.0.2.dmg";
       locale = "km";
       arch = "mac";
-      sha256 = "f2edb513da36053f0f2315eee969cb67749b019d56d5d1345ab5da6b3ac4633c";
+      sha256 = "ed6aca90528c20bd951a684c701a8c2b4e3bcbb2682a75e941e0d71910ea8fd8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/kn/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/kn/Firefox%20162.0.2.dmg";
       locale = "kn";
       arch = "mac";
-      sha256 = "a4fc84a1b4e607b30b6867a45c0a4161d4ffd7a1210908a8d5ad9fc65e54895f";
+      sha256 = "4142f745bdcc56b774f8c3981a30c921f72517132a8edebb23e3ffc7d9f5a742";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/ko/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/ko/Firefox%20162.0.2.dmg";
       locale = "ko";
       arch = "mac";
-      sha256 = "57f5bcd0ef808aaf79fe13984a689c2915193fb4b18ed2b79531197a8c4faa85";
+      sha256 = "19a22cfaf4a010554df48a1b8233b31ea1ddc24ad144e6d41ac5b1853dfbe664";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/lij/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/lij/Firefox%20162.0.2.dmg";
       locale = "lij";
       arch = "mac";
-      sha256 = "cfc03856a5fdc2689a6c2a4ac858bade2bd2a06a628bd2d62465bfaf509932cb";
+      sha256 = "8abcd40e2a6b27e8a6c708a26c7593286d951462c57ac917c87c8c6ec9bf02f8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/lt/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/lt/Firefox%20162.0.2.dmg";
       locale = "lt";
       arch = "mac";
-      sha256 = "430ab9f11ca6af8d7f63cb2be2b2d39e454ce034564f59c5bcef488bf9ee96cf";
+      sha256 = "6d988b8a47365ed66993d6465f795aed347b7eab758406374ac9ca97a038559a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/lv/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/lv/Firefox%20162.0.2.dmg";
       locale = "lv";
       arch = "mac";
-      sha256 = "a34277aa9544d5be54897b1d18d5f3f2a9f49a46e498416920b3e8231c459cf2";
+      sha256 = "5a6f94032db878b3460a0e142059ea12e24efb149da309409bd9dd28b14f572c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/mk/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/mk/Firefox%20162.0.2.dmg";
       locale = "mk";
       arch = "mac";
-      sha256 = "bdd72604b21c558a564559bb74d4abecdc27790091a232d8aacc5f44fc7a816b";
+      sha256 = "5b7b1b737ca62182cbda004d4f4fcab7a8c2fe67d5ce61c7639f3b1bbd5f3683";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/mr/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/mr/Firefox%20162.0.2.dmg";
       locale = "mr";
       arch = "mac";
-      sha256 = "97df4e3f580cdaa9cd0b6084e50ca5ac905ed64a70f519b224bc193eb2110864";
+      sha256 = "efc22c227383f511db7019ff711e988563e69a97925555a75faf723754842fc8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/ms/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/ms/Firefox%20162.0.2.dmg";
       locale = "ms";
       arch = "mac";
-      sha256 = "efd79fec0b7c74da90b0045137626cfde23b7b351af555242f336abe95e3317f";
+      sha256 = "7164bb4be92ff9c7faef92bb41c2c07ced94b62ef2440cc66245a88065d0ced9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/my/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/my/Firefox%20162.0.2.dmg";
       locale = "my";
       arch = "mac";
-      sha256 = "b4d83b6c27bb6d4c68b0343ec3cad7756d7eb37795e7db0cc7cdc34f5e88359f";
+      sha256 = "c92083ff40e22363887151df03892849279f8624529a350a71796a036d449bef";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/nb-NO/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/nb-NO/Firefox%20162.0.2.dmg";
       locale = "nb-NO";
       arch = "mac";
-      sha256 = "9036e5664ebc98dbb532acc020b03721ca4368186a98ff3cdbf19ef9d382e377";
+      sha256 = "fd48aea38cb11d00ae70662c2f756f3e5a4f5cad4f754c66de91dafca3c65e28";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/ne-NP/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/ne-NP/Firefox%20162.0.2.dmg";
       locale = "ne-NP";
       arch = "mac";
-      sha256 = "97f407e138f0320a5973e4289bf823a33aa90f1fc1482fde9d99eab69ad34292";
+      sha256 = "c487a596f8ee8ea55820db26a837288a995f6cd21bf646718470557546aaa48f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/nl/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/nl/Firefox%20162.0.2.dmg";
       locale = "nl";
       arch = "mac";
-      sha256 = "80dfe789794f793ee83a385e696b236c8b627fce326b82c774b0dd11c53210ee";
+      sha256 = "ab9e2ad0a74631dc6c144d016382de249e1bd2cf6a2ede3374cbb1ad1f845744";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/nn-NO/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/nn-NO/Firefox%20162.0.2.dmg";
       locale = "nn-NO";
       arch = "mac";
-      sha256 = "98e80e24ad53d88a1aa63089ff725d662c37d9eec5f99f85765a0a844eedb021";
+      sha256 = "cad23da5ed88ce24ce250518a128092adf9248ff352bc1a7deffbb2b9b77f57e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/oc/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/oc/Firefox%20162.0.2.dmg";
       locale = "oc";
       arch = "mac";
-      sha256 = "3ebe126f533dfc3c524eeedc83df8300c3730ec171c2786d1d8b73db98293f2e";
+      sha256 = "35e0fab5caf2ef3935a1481281ae28d2d06b6111ae44fc4b758508c9cfaf05ce";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/pa-IN/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/pa-IN/Firefox%20162.0.2.dmg";
       locale = "pa-IN";
       arch = "mac";
-      sha256 = "8c150c02704c3b8dc62495f2ff68b1d000c8ccde16495b95fffe14a3cdc58499";
+      sha256 = "4779854efba4487353cb0832363c8be91e3c8ab99cc6373fd6c220bec24fac12";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/pl/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/pl/Firefox%20162.0.2.dmg";
       locale = "pl";
       arch = "mac";
-      sha256 = "21ebe2c6907700fde3849ca75f54bebc298e1dd5968f70462d5d00c80d9ecb44";
+      sha256 = "ae8074ea629fd09201f713c1d4f5126a377ab85ebd2f385878bb98de718e8ea2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/pt-BR/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/pt-BR/Firefox%20162.0.2.dmg";
       locale = "pt-BR";
       arch = "mac";
-      sha256 = "301244182176ec14b34b07adffc357405662f60fa489b7bd289ca9bdebe1b8f7";
+      sha256 = "e88aca3870fb13c2002a1166a790b0fd4eb1fd3c0002dadffb8a3efc0a8fdba7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/pt-PT/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/pt-PT/Firefox%20162.0.2.dmg";
       locale = "pt-PT";
       arch = "mac";
-      sha256 = "38ad0ddc71b70ed7c640967f5555d8f7c83dccc29e48e41e396d7d15810ebbf8";
+      sha256 = "34bcb34e2120bd2ddca4837e3c96aeb6951f64686ea6c6cf160bf2c159fb3843";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/rm/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/rm/Firefox%20162.0.2.dmg";
       locale = "rm";
       arch = "mac";
-      sha256 = "9b06d47cc39c11fed23e15aa22b1a7ba0e39c8b5ca216c813e2805edbf566dcd";
+      sha256 = "69006f0847d1b36ce71e495822df1bc34c1295aebcb317c212d4533d1e3f9c17";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/ro/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/ro/Firefox%20162.0.2.dmg";
       locale = "ro";
       arch = "mac";
-      sha256 = "929da7f839e728b9b1b5b584ef732677ca2bafb52423ec2130a66037494e18e3";
+      sha256 = "3ee417e2e2968fe4fbc4f866e06182ddd91951224f2e84e940069564d1abc0df";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/ru/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/ru/Firefox%20162.0.2.dmg";
       locale = "ru";
       arch = "mac";
-      sha256 = "acc6bed37a5822691b429b28cdf80cf5f362c918da26b705bacf5536483c15d4";
+      sha256 = "f740fad1a7cc536e76df02e1d00e0bd6653bbdf059a667790d42c63130f38426";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/sat/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/sat/Firefox%20162.0.2.dmg";
       locale = "sat";
       arch = "mac";
-      sha256 = "e9b5b30e2afe4b709070637087f889efc577b22e0c8ebba5af6b8e89775bd5fe";
+      sha256 = "cf8f65ba74398dc4b1480cb70d3ccb66f675f2b124e3a80c3f6015881b7f555b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/sc/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/sc/Firefox%20162.0.2.dmg";
       locale = "sc";
       arch = "mac";
-      sha256 = "7602807fac5070ae17cbc12172b4606c1ebe48d08e5e8374f4281eb0ec550cfc";
+      sha256 = "c48b21a17d69e0d9ae00d163417fc73a1934af74f5042bf6a778ad7afc9f2a8b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/sco/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/sco/Firefox%20162.0.2.dmg";
       locale = "sco";
       arch = "mac";
-      sha256 = "ec184204dcb465f828fb28ce75f407531a8b9046b7ad2e1149eedc4efddd3c17";
+      sha256 = "096a26db81104811a17ae5d015a50d5944c4cccaba58b8aa0ab4365556dd5a65";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/si/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/si/Firefox%20162.0.2.dmg";
       locale = "si";
       arch = "mac";
-      sha256 = "730cecd8d2494ff1385ea342aaca01fc46998f7a59fb2dc0a03627cf198ad0e0";
+      sha256 = "323c84b2a6d77896e416b87eaa8d338ff981d16212d2188863e7c4c98f58149c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/sk/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/sk/Firefox%20162.0.2.dmg";
       locale = "sk";
       arch = "mac";
-      sha256 = "4db818dec8be1ffed997a780cf5f0fbfbef06521a551f70012c435cfc9056c66";
+      sha256 = "5df5e3c28a38eadc3b54c31039a1d1dd2e1071f39e9009106eed03ee5e63760c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/skr/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/skr/Firefox%20162.0.2.dmg";
       locale = "skr";
       arch = "mac";
-      sha256 = "25ddef148046a3b4c3ec6674439675d4b46b3aa5efaf32878fb3efd95864705a";
+      sha256 = "dfdb7cf70e8651b2bac20377c0f45b3648e97b6feb11024c739addb3259a2107";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/sl/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/sl/Firefox%20162.0.2.dmg";
       locale = "sl";
       arch = "mac";
-      sha256 = "ae151c3d415d5e0bf286b453caa3e98e2ca898b7f0709a38b836c45db178d6b0";
+      sha256 = "a139ad361609a4a46df15b3f407b83c64dfe426e205e1b9e06a77be794483714";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/son/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/son/Firefox%20162.0.2.dmg";
       locale = "son";
       arch = "mac";
-      sha256 = "f3e184b55a009a0289aab1f9edb11a2b04c9e0aa14d74b409dfa20cf1a901bb6";
+      sha256 = "c0dd465a1d8b8a75f77ff1569f099c69f33308ca3c6e32fc1ae1c54e4ba39da1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/sq/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/sq/Firefox%20162.0.2.dmg";
       locale = "sq";
       arch = "mac";
-      sha256 = "11d003cbffb3ac7ae2cc14c2a173b6c00c2c8112b132b69a47f2268a409fb145";
+      sha256 = "054ef91fc5b0deed8ad89a6056750188e12635318b1b13a4b2e1b2101d31b478";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/sr/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/sr/Firefox%20162.0.2.dmg";
       locale = "sr";
       arch = "mac";
-      sha256 = "c9425a7edc98246a46ddd6f282c383506c095695e90632366680e2c8b057e67d";
+      sha256 = "dbe061f4813a9fe59de0b597ecdd5ad043c2dd0b968e73841736e41c0c000439";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/sv-SE/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/sv-SE/Firefox%20162.0.2.dmg";
       locale = "sv-SE";
       arch = "mac";
-      sha256 = "535fa357cb211703be49c186e8a23e145fbefedd193643caa6047c90b694bea1";
+      sha256 = "83da2bbc217b6debdfce0de25bbe1911c5e9517f5075e6e5b1af1b361c908e52";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/szl/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/szl/Firefox%20162.0.2.dmg";
       locale = "szl";
       arch = "mac";
-      sha256 = "5c46cd2a18c447cd45eb69ae9924ac5e8caaf62d037d1bf6c4ead31af583147c";
+      sha256 = "c2dec8dfe327d46203c635935d96ffa41c60e698ab440a0518fa6e2f68a2a064";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/ta/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/ta/Firefox%20162.0.2.dmg";
       locale = "ta";
       arch = "mac";
-      sha256 = "734176144c0484c5f7c13074064e85b51a5f4d35ec125ff73710baf8e79fd8dc";
+      sha256 = "2a97c044027b425299b8ac4112956d9fbd305b9726bd95f34036891ace6e91dd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/te/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/te/Firefox%20162.0.2.dmg";
       locale = "te";
       arch = "mac";
-      sha256 = "33ced5682965351576582f1bb623d50550b0605366cd42434456a2e7e8bfbfb9";
+      sha256 = "eb49df59fd9d15e54c7ff86b6606558176a4e37829d0d2ce607fe7f7b03af161";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/tg/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/tg/Firefox%20162.0.2.dmg";
       locale = "tg";
       arch = "mac";
-      sha256 = "ebbe8a65a7771d96eb50a66462ffaa8c494cbc7fb0d3fa3fc08ce3c5c7e88670";
+      sha256 = "4bd03ac5e4725c991848bd546f4f6995ce0db825933717a926e5f92fe3366a0a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/th/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/th/Firefox%20162.0.2.dmg";
       locale = "th";
       arch = "mac";
-      sha256 = "09b1aa71bedf04e443da0ad9ed06c48a38b54e5fea8224f6a6d1c72aebb985fe";
+      sha256 = "0109cc530fbccfe41b019cb66d780c0a7276c4159325e0ddf53f4086f697fdc8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/tl/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/tl/Firefox%20162.0.2.dmg";
       locale = "tl";
       arch = "mac";
-      sha256 = "e3da47062a88955d89deb2137883a3e68e9c05665bdc6d189cbd2684b63e1735";
+      sha256 = "e34b77258b48d3a97437ea54cb192a0cbcbb29f888d597822ca37072285e57f3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/tr/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/tr/Firefox%20162.0.2.dmg";
       locale = "tr";
       arch = "mac";
-      sha256 = "808756a742b4f97b76b5ea69562cc73eb664de8b2c25cc82cb8e1c0b423bf6bc";
+      sha256 = "b575811ecd3dd37f91ca214b5a1ed6dc87251188671b1e315dfe794d59758e63";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/trs/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/trs/Firefox%20162.0.2.dmg";
       locale = "trs";
       arch = "mac";
-      sha256 = "eeb9e3d1326bd271bfbe13b6597900699731a4b82ea44d7bb9c656bfd5c39b50";
+      sha256 = "7ad59b548d5976396268effd13e2f053a7f24ad3079a1bbe0a9033a29af41511";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/uk/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/uk/Firefox%20162.0.2.dmg";
       locale = "uk";
       arch = "mac";
-      sha256 = "c853df8953ecf04131087f4a7527a473846a4bedd9b6fa0be74c103a1a3219a7";
+      sha256 = "be69eb097fc36463c6043b814bff274340671f5b790b1ff3caf50a23da1e8775";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/ur/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/ur/Firefox%20162.0.2.dmg";
       locale = "ur";
       arch = "mac";
-      sha256 = "b2519fde9ca5db9a04ccebfc834d9b9d97e096a8df4f1c2ddbef96b2e1804bb1";
+      sha256 = "26f4f5b34e4bf8b1605e6d28d5b04a5ec47418d235c84e6cfe5befd89c043f47";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/uz/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/uz/Firefox%20162.0.2.dmg";
       locale = "uz";
       arch = "mac";
-      sha256 = "8ed2f606d87d67c51a1d6b25276116017e7f1668f80c264be87a10be0cbec606";
+      sha256 = "7e7e3d5df71d0300470b1f18383a71224ec785ef9986e590b6ce84a747b79f79";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/vi/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/vi/Firefox%20162.0.2.dmg";
       locale = "vi";
       arch = "mac";
-      sha256 = "ef56c8bfa366261c0d5ea8d788f6d584a5d0bdc27332b191a36699b97cdf4f91";
+      sha256 = "1a37a4af21ae5927d962097fe78b5166a3c5346446187ec9fa37f547f26415a5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/xh/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/xh/Firefox%20162.0.2.dmg";
       locale = "xh";
       arch = "mac";
-      sha256 = "4f1ec5610717fc154dc61284a6f05da2f9f4910c997ccff5dab53833b6a16171";
+      sha256 = "c934328bf07756ba7e19c1e1a0ee0fcdc573fd2aa24137185537cbca99092b72";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/zh-CN/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/zh-CN/Firefox%20162.0.2.dmg";
       locale = "zh-CN";
       arch = "mac";
-      sha256 = "b91c37bd376d1632d828b160ce6c73816482f73adfc944ca4323ee7e33369dcd";
+      sha256 = "9ab1b3f1643045c5d41b6f6beae265f001085a869a97e70ca556fa6b574661a7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.1/mac/zh-TW/Firefox%20162.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0.2/mac/zh-TW/Firefox%20162.0.2.dmg";
       locale = "zh-TW";
       arch = "mac";
-      sha256 = "3b09e40bc733d5afa1bbcb08cc68c7e8e8dfcbc655594423ad6c5423f259bf3d";
+      sha256 = "7c1b20b93b1e623a880042c852928ee67ada980ded8a4eb655b8f7a3c22f4420";
     }
   ];
 }
