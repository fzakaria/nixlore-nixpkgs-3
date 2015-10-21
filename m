From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] configuration-hackage2nix.yaml: update broken builds
Date: Wed, 21 Oct 2015 14:31:25 +0000
Message-ID: <10514.patch.b7fe1e2e6c49@nixpkgs.nixlore.dev>
In-Reply-To: <10514@nixpkgs.nixlore.dev>
References: <10514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10514/commits/b7fe1e2e6c49ea4cf7104610427268f1df35c255
X-GitHub-Login: aborsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-hackage2nix.yaml            | 74 ++++++++++++++++++-
 1 file changed, 73 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 3fc7731ef053..47411be58562 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -1805,7 +1805,6 @@ dont-distribute-packages:
   HsHaruPDF:                                    [ i686-linux, x86_64-linux, x86_64-darwin ]
   HSHHelpers:                                   [ i686-linux, x86_64-linux, x86_64-darwin ]
   HsHyperEstraier:                              [ i686-linux, x86_64-linux, x86_64-darwin ]
-  hsignal:                                      [ i686-linux, x86_64-linux, x86_64-darwin ]
   hSimpleDB:                                    [ i686-linux, x86_64-linux, x86_64-darwin ]
   hs-java:                                      [ i686-linux, x86_64-linux, x86_64-darwin ]
   hs-json-rpc:                                  [ i686-linux, x86_64-linux, x86_64-darwin ]
@@ -3763,3 +3762,76 @@ dont-distribute-packages:
   zsh-battery:                                  [ i686-linux, x86_64-linux, x86_64-darwin ]
   ztail:                                        [ i686-linux, x86_64-linux, x86_64-darwin ]
   Zwaluw:                                       [ i686-linux, x86_64-linux, x86_64-darwin ]
+  ADPfusion:                                    [ i686-linux, x86_64-linux, x86_64-darwin ]
+  AlignmentAlgorithms:                          [ i686-linux, x86_64-linux, x86_64-darwin ]
+  BiobaseTypes:                                 [ i686-linux, x86_64-linux, x86_64-darwin ]
+  BiobaseXNA:                                   [ i686-linux, x86_64-linux, x86_64-darwin ]
+  FormalGrammars:                               [ i686-linux, x86_64-linux, x86_64-darwin ]
+  GenussFold:                                   [ i686-linux, x86_64-linux, x86_64-darwin ]
+  GeocoderOpenCage:                             [ i686-linux, x86_64-linux, x86_64-darwin ]
+  GrammarProducts:                              [ i686-linux, x86_64-linux, x86_64-darwin ]
+  HaskellLM:                                    [ i686-linux, x86_64-linux, x86_64-darwin ]
+  LambdaNet:                                    [ i686-linux, x86_64-linux, x86_64-darwin ]
+  OrderedBits:                                  [ i686-linux, x86_64-linux, x86_64-darwin ]
+  PrimitiveArray:                               [ i686-linux, x86_64-linux, x86_64-darwin ]
+  QuadEdge:                                     [ i686-linux, x86_64-linux, x86_64-darwin ]
+  Slides:                                       [ i686-linux, x86_64-linux, x86_64-darwin ]
+  TBit:                                         [ i686-linux, x86_64-linux, x86_64-darwin ]
+  atomic-primops-vector:                        [ i686-linux, x86_64-linux, x86_64-darwin ]
+  bitstream:                                    [ i686-linux, x86_64-linux, x86_64-darwin ]
+  bitvec:                                       [ i686-linux, x86_64-linux, x86_64-darwin ]
+  cacophony:                                    [ i686-linux, x86_64-linux, x86_64-darwin ]
+  compensated:                                  [ i686-linux, x86_64-linux, x86_64-darwin ]
+  conduit-audio-sndfile:                        [ i686-linux, x86_64-linux, x86_64-darwin ]
+  dph-prim-seq:                                 [ i686-linux, x86_64-linux, x86_64-darwin ]
+  eventloop:                                    [ i686-linux, x86_64-linux, x86_64-darwin ]
+  fastbayes:                                    [ i686-linux, x86_64-linux, x86_64-darwin ]
+  flowdock-rest:                                [ i686-linux, x86_64-linux, x86_64-darwin ]
+  full-text-search:                             [ i686-linux, x86_64-linux, x86_64-darwin ]
+  gloss-banana:                                 [ i686-linux, x86_64-linux, x86_64-darwin ]
+  haskell-mpi:                                  [ i686-linux, x86_64-linux, x86_64-darwin ]
+  hfoil:                                        [ i686-linux, x86_64-linux, x86_64-darwin ]
+  hmatrix-mmap:                                 [ i686-linux, x86_64-linux, x86_64-darwin ]
+  hmatrix-nipals:                               [ i686-linux, x86_64-linux, x86_64-darwin ]
+  hmatrix-repa:                                 [ i686-linux, x86_64-linux, x86_64-darwin ]
+  hmatrix-svdlibc:                              [ i686-linux, x86_64-linux, x86_64-darwin ]
+  hnetcdf:                                      [ i686-linux, x86_64-linux, x86_64-darwin ]
+  hs-duktape:                                   [ i686-linux, x86_64-linux, x86_64-darwin ]
+  hsc3-auditor:                                 [ i686-linux, x86_64-linux, x86_64-darwin ]
+  hsc3-sf-hsndfile:                             [ i686-linux, x86_64-linux, x86_64-darwin ]
+  hsndfile-vector:                              [ i686-linux, x86_64-linux, x86_64-darwin ]
+  hsndfile:                                     [ i686-linux, x86_64-linux, x86_64-darwin ]
+  hworker-ses:                                  [ i686-linux, x86_64-linux, x86_64-darwin ]
+  hworker:                                      [ i686-linux, x86_64-linux, x86_64-darwin ]
+  inline-r:                                     [ i686-linux, x86_64-linux, x86_64-darwin ]
+  jacobi-roots:                                 [ i686-linux, x86_64-linux, x86_64-darwin ]
+  lagrangian:                                   [ i686-linux, x86_64-linux, x86_64-darwin ]
+  levmar:                                       [ i686-linux, x86_64-linux, x86_64-darwin ]
+  libssh2:                                      [ i686-linux, x86_64-linux, x86_64-darwin ]
+  linda:                                        [ i686-linux, x86_64-linux, x86_64-darwin ]
+  linear-circuit:                               [ i686-linux, x86_64-linux, x86_64-darwin ]
+  magico:                                       [ i686-linux, x86_64-linux, x86_64-darwin ]
+  manifold-random:                              [ i686-linux, x86_64-linux, x86_64-darwin ]
+  manifolds:                                    [ i686-linux, x86_64-linux, x86_64-darwin ]
+  netlink:                                      [ i686-linux, x86_64-linux, x86_64-darwin ]
+  oidc-client:                                  [ i686-linux, x86_64-linux, x86_64-darwin ]
+  parser241:                                    [ i686-linux, x86_64-linux, x86_64-darwin ]
+  phone-numbers:                                [ i686-linux, x86_64-linux, x86_64-darwin ]
+  ply-loader:                                   [ i686-linux, x86_64-linux, x86_64-darwin ]
+  polysoup:                                     [ i686-linux, x86_64-linux, x86_64-darwin ]
+  prologue:                                     [ i686-linux, x86_64-linux, x86_64-darwin ]
+  qt:                                           [ i686-linux, x86_64-linux, x86_64-darwin ]
+  repa-sndfile:                                 [ i686-linux, x86_64-linux, x86_64-darwin ]
+  repa-stream:                                  [ i686-linux, x86_64-linux, x86_64-darwin ]
+  resistor-cube:                                [ i686-linux, x86_64-linux, x86_64-darwin ]
+  sde-solver:                                   [ i686-linux, x86_64-linux, x86_64-darwin ]
+  sdr:                                          [ i686-linux, x86_64-linux, x86_64-darwin ]
+  singleton-nats:                               [ i686-linux, x86_64-linux, x86_64-darwin ]
+  spsa:                                         [ i686-linux, x86_64-linux, x86_64-darwin ]
+  subhask:                                      [ i686-linux, x86_64-linux, x86_64-darwin ]
+  tip-haskell-frontend:                         [ i686-linux, x86_64-linux, x86_64-darwin ]
+  tip-lib:                                      [ i686-linux, x86_64-linux, x86_64-darwin ]
+  transient:                                    [ i686-linux, x86_64-linux, x86_64-darwin ]
+  twentefp-eventloop-trees:                     [ i686-linux, x86_64-linux, x86_64-darwin ]
+  tz:                                           [ i686-linux, x86_64-linux, x86_64-darwin ]
+  yesod-content-pdf:                            [ i686-linux, x86_64-linux, x86_64-darwin ]
