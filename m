From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] treewide: remove goPackagePath where no longer needed
Date: Thu, 01 Nov 2018 15:48:22 +0000
Message-ID: <49595.patch.56b64f90babf@nixpkgs.nixlore.dev>
In-Reply-To: <49595@nixpkgs.nixlore.dev>
References: <49595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49595/commits/56b64f90babf4ebf7b037624f2fd2561483163fe
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/altcoins/go-ethereum.nix                       | 1 -
 pkgs/applications/editors/micro/default.nix                      | 1 -
 pkgs/applications/graphics/meme/default.nix                      | 1 -
 pkgs/applications/misc/archiver/default.nix                      | 1 -
 pkgs/applications/misc/autospotting/default.nix                  | 1 -
 pkgs/applications/misc/exercism/default.nix                      | 1 -
 pkgs/applications/misc/hivemind/default.nix                      | 1 -
 pkgs/applications/misc/hugo/default.nix                          | 1 -
 pkgs/applications/misc/mqtt-bench/default.nix                    | 1 -
 pkgs/applications/misc/overmind/default.nix                      | 1 -
 pkgs/applications/misc/syncthing-tray/default.nix                | 1 -
 pkgs/applications/misc/terminal-parrot/default.nix               | 1 -
 pkgs/applications/misc/todolist/default.nix                      | 1 -
 pkgs/applications/misc/wtf/default.nix                           | 1 -
 pkgs/applications/networking/c14/default.nix                     | 1 -
 pkgs/applications/networking/cloudflared/default.nix             | 1 -
 pkgs/applications/networking/cluster/docker-machine/xhyve.nix    | 1 -
 pkgs/applications/networking/cluster/helmfile/default.nix        | 1 -
 pkgs/applications/networking/cluster/heptio-ark/default.nix      | 1 -
 pkgs/applications/networking/cluster/hetzner-kube/default.nix    | 1 -
 pkgs/applications/networking/cluster/kompose/default.nix         | 1 -
 pkgs/applications/networking/cluster/kontemplate/default.nix     | 1 -
 pkgs/applications/networking/cluster/ksonnet/default.nix         | 1 -
 pkgs/applications/networking/cluster/kubecfg/default.nix         | 1 -
 pkgs/applications/networking/cluster/kubeval/default.nix         | 1 -
 pkgs/applications/networking/cluster/nomad/default.nix           | 1 -
 pkgs/applications/networking/cluster/pachyderm/default.nix       | 1 -
 pkgs/applications/networking/cluster/stern/default.nix           | 1 -
 pkgs/applications/networking/cluster/terraform-docs/default.nix  | 1 -
 .../networking/cluster/terraform-inventory/default.nix           | 1 -
 .../networking/cluster/terraform-providers/default.nix           | 1 -
 .../networking/cluster/terraform-providers/gandi/default.nix     | 1 -
 .../networking/cluster/terraform-providers/ibm/default.nix       | 1 -
 .../networking/cluster/terraform-providers/libvirt/default.nix   | 1 -
 pkgs/applications/networking/cluster/terragrunt/default.nix      | 1 -
 pkgs/applications/networking/drive/default.nix                   | 1 -
 pkgs/applications/networking/gdrive/default.nix                  | 1 -
 .../applications/networking/instant-messengers/coyim/default.nix | 1 -
 .../networking/instant-messengers/slack-term/default.nix         | 1 -
 .../networking/instant-messengers/xmpp-client/default.nix        | 1 -
 pkgs/applications/networking/ipfs-migrator/default.nix           | 1 -
 pkgs/applications/networking/ipfs/default.nix                    | 1 -
 pkgs/applications/networking/ipget/default.nix                   | 1 -
 pkgs/applications/networking/sync/desync/default.nix             | 1 -
 pkgs/applications/networking/sync/rclone/default.nix             | 1 -
 .../version-management/git-and-tools/ghq/default.nix             | 1 -
 .../version-management/git-and-tools/git-appraise/default.nix    | 1 -
 .../version-management/git-and-tools/lab/default.nix             | 1 -
 pkgs/applications/version-management/git-lfs/1.nix               | 1 -
 pkgs/applications/version-management/git-lfs/default.nix         | 1 -
 pkgs/applications/version-management/git-sizer/default.nix       | 1 -
 pkgs/applications/version-management/gogs/default.nix            | 1 -
 pkgs/applications/virtualization/docker/distribution.nix         | 1 -
 pkgs/applications/virtualization/docker/proxy.nix                | 1 -
 pkgs/applications/virtualization/ecs-agent/default.nix           | 1 -
 pkgs/development/interpreters/joker/default.nix                  | 1 -
 pkgs/development/tools/asmfmt/default.nix                        | 1 -
 pkgs/development/tools/azcopy/default.nix                        | 1 -
 .../tools/build-managers/bazel/buildtools/default.nix            | 1 -
 pkgs/development/tools/build-managers/mage/default.nix           | 1 -
 pkgs/development/tools/compile-daemon/default.nix                | 1 -
 .../tools/continuous-integration/drone-cli/default.nix           | 1 -
 pkgs/development/tools/continuous-integration/drone/default.nix  | 1 -
 pkgs/development/tools/corgi/default.nix                         | 1 -
 pkgs/development/tools/database/dbmate/default.nix               | 1 -
 pkgs/development/tools/deadcode/default.nix                      | 1 -
 pkgs/development/tools/delve/default.nix                         | 1 -
 pkgs/development/tools/dep/default.nix                           | 1 -
 pkgs/development/tools/dep2nix/default.nix                       | 1 -
 pkgs/development/tools/easyjson/default.nix                      | 1 -
 pkgs/development/tools/ejson/default.nix                         | 1 -
 pkgs/development/tools/errcheck/default.nix                      | 1 -
 pkgs/development/tools/gauge/default.nix                         | 1 -
 pkgs/development/tools/gdm/default.nix                           | 1 -
 pkgs/development/tools/glide/default.nix                         | 1 -
 pkgs/development/tools/gllvm/default.nix                         | 1 -
 pkgs/development/tools/glock/default.nix                         | 1 -
 pkgs/development/tools/go-bindata-assetfs/default.nix            | 1 -
 pkgs/development/tools/go-junit-report/default.nix               | 1 -
 pkgs/development/tools/go-langserver/default.nix                 | 1 -
 pkgs/development/tools/go-motion/default.nix                     | 1 -
 pkgs/development/tools/go-outline/default.nix                    | 1 -
 pkgs/development/tools/go-protobuf/default.nix                   | 1 -
 pkgs/development/tools/go-symbols/default.nix                    | 1 -
 pkgs/development/tools/goa/default.nix                           | 1 -
 pkgs/development/tools/gocode-gomod/default.nix                  | 1 -
 pkgs/development/tools/gocode/default.nix                        | 1 -
 pkgs/development/tools/goconst/default.nix                       | 1 -
 pkgs/development/tools/goconvey/default.nix                      | 1 -
 pkgs/development/tools/gocyclo/default.nix                       | 1 -
 pkgs/development/tools/gogetdoc/default.nix                      | 1 -
 pkgs/development/tools/golangci-lint/default.nix                 | 1 -
 pkgs/development/tools/gometalinter/default.nix                  | 1 -
 pkgs/development/tools/gomodifytags/default.nix                  | 1 -
 pkgs/development/tools/gopkgs/default.nix                        | 1 -
 pkgs/development/tools/gosec/default.nix                         | 1 -
 pkgs/development/tools/gotests/default.nix                       | 1 -
 pkgs/development/tools/govendor/default.nix                      | 1 -
 pkgs/development/tools/gox/default.nix                           | 1 -
 pkgs/development/tools/gron/default.nix                          | 1 -
 pkgs/development/tools/hcloud/default.nix                        | 1 -
 pkgs/development/tools/iferr/default.nix                         | 1 -
 pkgs/development/tools/impl/default.nix                          | 1 -
 pkgs/development/tools/ineffassign/default.nix                   | 1 -
 pkgs/development/tools/jid/default.nix                           | 1 -
 pkgs/development/tools/jmespath/default.nix                      | 1 -
 pkgs/development/tools/jp/default.nix                            | 1 -
 pkgs/development/tools/json2hcl/default.nix                      | 1 -
 pkgs/development/tools/kexpand/default.nix                       | 1 -
 pkgs/development/tools/kube-prompt/default.nix                   | 1 -
 pkgs/development/tools/kubicorn/default.nix                      | 1 -
 pkgs/development/tools/lazygit/default.nix                       | 1 -
 pkgs/development/tools/leaps/default.nix                         | 1 -
 pkgs/development/tools/librarian-puppet-go/default.nix           | 1 -
 pkgs/development/tools/maligned/default.nix                      | 1 -
 pkgs/development/tools/manul/default.nix                         | 1 -
 pkgs/development/tools/misc/elfinfo/default.nix                  | 1 -
 pkgs/development/tools/misc/hound/default.nix                    | 1 -
 pkgs/development/tools/misc/linuxkit/default.nix                 | 1 -
 pkgs/development/tools/misc/md2man/default.nix                   | 1 -
 pkgs/development/tools/misc/moby/default.nix                     | 1 -
 pkgs/development/tools/mustache-go/default.nix                   | 1 -
 pkgs/development/tools/packer/default.nix                        | 1 -
 pkgs/development/tools/pet/default.nix                           | 1 -
 pkgs/development/tools/quicktemplate/default.nix                 | 1 -
 pkgs/development/tools/reflex/default.nix                        | 1 -
 pkgs/development/tools/reftools/default.nix                      | 1 -
 pkgs/development/tools/richgo/default.nix                        | 1 -
 pkgs/development/tools/textql/default.nix                        | 1 -
 pkgs/development/tools/toxiproxy/default.nix                     | 1 -
 pkgs/development/tools/tychus/default.nix                        | 1 -
 pkgs/development/tools/unconvert/default.nix                     | 1 -
 pkgs/development/tools/vndr/default.nix                          | 1 -
 pkgs/development/tools/vultr/default.nix                         | 1 -
 pkgs/development/tools/yaml2json/default.nix                     | 1 -
 pkgs/development/web/minify/default.nix                          | 1 -
 pkgs/misc/logging/beats/5.x.nix                                  | 1 -
 pkgs/misc/logging/beats/6.x.nix                                  | 1 -
 pkgs/os-specific/linux/fscrypt/default.nix                       | 1 -
 pkgs/servers/caddy/default.nix                                   | 1 -
 pkgs/servers/cayley/default.nix                                  | 1 -
 pkgs/servers/consul/default.nix                                  | 1 -
 pkgs/servers/dgraph/default.nix                                  | 1 -
 pkgs/servers/dns/coredns/default.nix                             | 1 -
 pkgs/servers/echoip/default.nix                                  | 1 -
 pkgs/servers/etcd/default.nix                                    | 1 -
 pkgs/servers/gnatsd/default.nix                                  | 1 -
 pkgs/servers/gotty/default.nix                                   | 1 -
 pkgs/servers/holochain-go/default.nix                            | 1 -
 pkgs/servers/http/webhook/default.nix                            | 1 -
 pkgs/servers/hydron/default.nix                                  | 1 -
 pkgs/servers/interlock/default.nix                               | 1 -
 pkgs/servers/livepeer/default.nix                                | 1 -
 pkgs/servers/mail/mailhog/default.nix                            | 1 -
 pkgs/servers/mattermost/matterircd.nix                           | 1 -
 pkgs/servers/meguca/default.nix                                  | 1 -
 pkgs/servers/mesos-dns/default.nix                               | 1 -
 pkgs/servers/minio/default.nix                                   | 1 -
 pkgs/servers/mirrorbits/default.nix                              | 1 -
 pkgs/servers/monitoring/consul-alerts/default.nix                | 1 -
 pkgs/servers/monitoring/grafana-reporter/default.nix             | 1 -
 pkgs/servers/monitoring/kapacitor/default.nix                    | 1 -
 pkgs/servers/monitoring/mtail/default.nix                        | 1 -
 pkgs/servers/monitoring/prometheus/bind-exporter.nix             | 1 -
 pkgs/servers/monitoring/prometheus/blackbox-exporter.nix         | 1 -
 pkgs/servers/monitoring/prometheus/consul-exporter.nix           | 1 -
 pkgs/servers/monitoring/prometheus/dnsmasq-exporter.nix          | 1 -
 pkgs/servers/monitoring/prometheus/dovecot-exporter.nix          | 1 -
 pkgs/servers/monitoring/prometheus/haproxy-exporter.nix          | 1 -
 pkgs/servers/monitoring/prometheus/mesos-exporter.nix            | 1 -
 pkgs/servers/monitoring/prometheus/mysqld-exporter.nix           | 1 -
 pkgs/servers/monitoring/prometheus/nginx-exporter.nix            | 1 -
 pkgs/servers/monitoring/prometheus/node-exporter.nix             | 1 -
 pkgs/servers/monitoring/prometheus/openvpn-exporter.nix          | 1 -
 pkgs/servers/monitoring/prometheus/prom2json.nix                 | 1 -
 pkgs/servers/monitoring/prometheus/pushgateway.nix               | 1 -
 pkgs/servers/monitoring/prometheus/snmp-exporter.nix             | 1 -
 pkgs/servers/monitoring/prometheus/statsd-bridge.nix             | 1 -
 pkgs/servers/monitoring/prometheus/surfboard-exporter.nix        | 1 -
 pkgs/servers/monitoring/telegraf/default.nix                     | 1 -
 pkgs/servers/monitoring/uchiwa/default.nix                       | 1 -
 pkgs/servers/nats-streaming-server/default.nix                   | 1 -
 pkgs/servers/nosql/influxdb/default.nix                          | 1 -
 pkgs/servers/nsq/default.nix                                     | 1 -
 pkgs/servers/oauth2_proxy/default.nix                            | 1 -
 pkgs/servers/serf/default.nix                                    | 1 -
 pkgs/servers/simplehttp2server/default.nix                       | 1 -
 pkgs/servers/skydns/default.nix                                  | 1 -
 pkgs/servers/traefik/default.nix                                 | 1 -
 pkgs/servers/trezord/default.nix                                 | 1 -
 pkgs/shells/zsh/antibody/default.nix                             | 1 -
 pkgs/tools/X11/go-sct/default.nix                                | 1 -
 pkgs/tools/X11/grobi/default.nix                                 | 1 -
 pkgs/tools/admin/amazon-ecr-credential-helper/default.nix        | 1 -
 pkgs/tools/admin/aws-env/default.nix                             | 1 -
 pkgs/tools/admin/aws-rotate-key/default.nix                      | 1 -
 pkgs/tools/admin/aws-vault/default.nix                           | 1 -
 pkgs/tools/admin/clair/default.nix                               | 1 -
 pkgs/tools/admin/docker-credential-gcr/default.nix               | 1 -
 pkgs/tools/admin/iamy/default.nix                                | 1 -
 pkgs/tools/admin/lego/default.nix                                | 1 -
 pkgs/tools/admin/scaleway-cli/default.nix                        | 1 -
 pkgs/tools/backup/diskrsync/default.nix                          | 1 -
 pkgs/tools/backup/wal-g/default.nix                              | 1 -
 pkgs/tools/misc/blsd/default.nix                                 | 1 -
 pkgs/tools/misc/direnv/default.nix                               | 1 -
 pkgs/tools/misc/docker-ls/default.nix                            | 1 -
 pkgs/tools/misc/envsubst/default.nix                             | 1 -
 pkgs/tools/misc/fsql/default.nix                                 | 1 -
 pkgs/tools/misc/fzf/default.nix                                  | 1 -
 pkgs/tools/misc/hyperledger-fabric/default.nix                   | 1 -
 pkgs/tools/misc/ical2org/default.nix                             | 1 -
 pkgs/tools/misc/kt/default.nix                                   | 1 -
 pkgs/tools/misc/massren/default.nix                              | 1 -
 pkgs/tools/misc/mmake/default.nix                                | 1 -
 pkgs/tools/misc/mongodb-tools/default.nix                        | 1 -
 pkgs/tools/misc/pgcenter/default.nix                             | 1 -
 pkgs/tools/misc/pgmetrics/default.nix                            | 1 -
 pkgs/tools/misc/phraseapp-client/default.nix                     | 1 -
 pkgs/tools/misc/powerline-go/default.nix                         | 1 -
 pkgs/tools/misc/systrayhelper/default.nix                        | 1 -
 pkgs/tools/misc/teleconsole/default.nix                          | 1 -
 pkgs/tools/misc/up/default.nix                                   | 1 -
 pkgs/tools/misc/xmonad-log/default.nix                           | 1 -
 pkgs/tools/networking/amass/default.nix                          | 1 -
 pkgs/tools/networking/assh/default.nix                           | 1 -
 pkgs/tools/networking/dd-agent/datadog-process-agent.nix         | 1 -
 pkgs/tools/networking/dd-agent/datadog-trace-agent.nix           | 1 -
 pkgs/tools/networking/dnscrypt-proxy/2.x/default.nix             | 1 -
 pkgs/tools/networking/flannel/default.nix                        | 1 -
 pkgs/tools/networking/goklp/default.nix                          | 1 -
 pkgs/tools/networking/httplab/default.nix                        | 1 -
 pkgs/tools/networking/kail/default.nix                           | 1 -
 pkgs/tools/networking/minio-client/default.nix                   | 1 -
 pkgs/tools/networking/qr-filetransfer/default.nix                | 1 -
 pkgs/tools/networking/shadowfox/default.nix                      | 1 -
 pkgs/tools/networking/skydive/default.nix                        | 1 -
 pkgs/tools/networking/subfinder/default.nix                      | 1 -
 pkgs/tools/package-management/morph/default.nix                  | 1 -
 pkgs/tools/package-management/nixops/nixops-dns.nix              | 1 -
 pkgs/tools/security/aws-okta/default.nix                         | 1 -
 pkgs/tools/security/bettercap/default.nix                        | 1 -
 pkgs/tools/security/certmgr/default.nix                          | 1 -
 pkgs/tools/security/certstrap/default.nix                        | 1 -
 pkgs/tools/security/cfssl/default.nix                            | 1 -
 pkgs/tools/security/gopass/default.nix                           | 1 -
 pkgs/tools/security/hologram/default.nix                         | 1 -
 pkgs/tools/security/kbfs/default.nix                             | 1 -
 pkgs/tools/security/keybase/default.nix                          | 1 -
 pkgs/tools/security/notary/default.nix                           | 1 -
 pkgs/tools/security/saml2aws/default.nix                         | 1 -
 pkgs/tools/system/confd/default.nix                              | 1 -
 pkgs/tools/system/consul-template/default.nix                    | 1 -
 pkgs/tools/system/ctop/default.nix                               | 1 -
 pkgs/tools/system/envconsul/default.nix                          | 1 -
 pkgs/tools/system/gotop/default.nix                              | 1 -
 pkgs/tools/system/journalbeat/default.nix                        | 1 -
 pkgs/tools/system/pcstat/default.nix                             | 1 -
 pkgs/tools/system/systemd-journal2gelf/default.nix               | 1 -
 pkgs/tools/text/gucci/default.nix                                | 1 -
 pkgs/tools/text/peco/default.nix                                 | 1 -
 pkgs/tools/text/platinum-searcher/default.nix                    | 1 -
 pkgs/tools/text/shfmt/default.nix                                | 1 -
 pkgs/tools/text/sift/default.nix                                 | 1 -
 pkgs/tools/text/vale/default.nix                                 | 1 -
 pkgs/tools/typesetting/mmark/default.nix                         | 1 -
 pkgs/tools/virtualization/awless/default.nix                     | 1 -
 pkgs/tools/virtualization/distrobuilder/default.nix              | 1 -
 pkgs/tools/virtualization/govc/default.nix                       | 1 -
 pkgs/tools/virtualization/marathonctl/default.nix                | 1 -
 270 files changed, 270 deletions(-)

diff --git a/pkgs/applications/altcoins/go-ethereum.nix b/pkgs/applications/altcoins/go-ethereum.nix
index 14bf13d8828e..19a40045f4ca 100644
--- a/pkgs/applications/altcoins/go-ethereum.nix
+++ b/pkgs/applications/altcoins/go-ethereum.nix
@@ -3,7 +3,6 @@
 buildGoPackage rec {
   name = "go-ethereum-${version}";
   version = "1.8.20";
-  goPackagePath = "github.com/ethereum/go-ethereum";
 
   # Fix for usb-related segmentation faults on darwin
   propagatedBuildInputs =
diff --git a/pkgs/applications/editors/micro/default.nix b/pkgs/applications/editors/micro/default.nix
index fab3646efdff..00933a86f51e 100644
--- a/pkgs/applications/editors/micro/default.nix
+++ b/pkgs/applications/editors/micro/default.nix
@@ -4,7 +4,6 @@ buildGoPackage  rec {
   name = "micro-${version}";
   version = "1.4.1";
 
-  goPackagePath = "github.com/zyedidia/micro";
 
   src = fetchFromGitHub {
     owner = "zyedidia";
diff --git a/pkgs/applications/graphics/meme/default.nix b/pkgs/applications/graphics/meme/default.nix
index 2fddc39e0d07..5c4700eaa311 100644
--- a/pkgs/applications/graphics/meme/default.nix
+++ b/pkgs/applications/graphics/meme/default.nix
@@ -6,7 +6,6 @@ buildGoPackage rec {
 
   owner = "nomad-software";
   repo = "meme";
-  goPackagePath = "github.com/${owner}/${repo}";
 
   src = fetchFromGitHub {
     inherit owner repo;
diff --git a/pkgs/applications/misc/archiver/default.nix b/pkgs/applications/misc/archiver/default.nix
index 25fafb604c33..a132c1f8949e 100644
--- a/pkgs/applications/misc/archiver/default.nix
+++ b/pkgs/applications/misc/archiver/default.nix
@@ -7,7 +7,6 @@ buildGoPackage rec {
   name = "archiver-${version}";
   version = "3.0.0";
 
-  goPackagePath = "github.com/mholt/archiver";
 
   src = fetchFromGitHub {
     owner = "mholt";
diff --git a/pkgs/applications/misc/autospotting/default.nix b/pkgs/applications/misc/autospotting/default.nix
index 2f38307ca1e5..e6a4ea278910 100644
--- a/pkgs/applications/misc/autospotting/default.nix
+++ b/pkgs/applications/misc/autospotting/default.nix
@@ -3,7 +3,6 @@
 buildGoPackage rec {
   name = "autospotting-${version}";
   version = "unstable-2018-11-17";
-  goPackagePath = "github.com/AutoSpotting/AutoSpotting";
 
   src = fetchFromGitHub {
     owner = "AutoSpotting";
diff --git a/pkgs/applications/misc/exercism/default.nix b/pkgs/applications/misc/exercism/default.nix
index 946f3695f166..091275e7a182 100644
--- a/pkgs/applications/misc/exercism/default.nix
+++ b/pkgs/applications/misc/exercism/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name    = "exercism-${version}";
   version = "3.0.9";
 
-  goPackagePath = "github.com/exercism/cli";
 
   src = fetchFromGitHub {
     owner  = "exercism";
diff --git a/pkgs/applications/misc/hivemind/default.nix b/pkgs/applications/misc/hivemind/default.nix
index 0431f35057be..d453713372f5 100644
--- a/pkgs/applications/misc/hivemind/default.nix
+++ b/pkgs/applications/misc/hivemind/default.nix
@@ -3,7 +3,6 @@
 buildGoPackage rec {
   name = "hivemind-${version}";
   version = "1.0.4";
-  goPackagePath = "github.com/DarthSim/hivemind";
 
   src = fetchFromGitHub {
     owner = "DarthSim";
diff --git a/pkgs/applications/misc/hugo/default.nix b/pkgs/applications/misc/hugo/default.nix
index 22badfc8cdd1..519a93e0f9b5 100644
--- a/pkgs/applications/misc/hugo/default.nix
+++ b/pkgs/applications/misc/hugo/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "hugo-${version}";
   version = "0.50";
 
-  goPackagePath = "github.com/gohugoio/hugo";
 
   src = fetchFromGitHub {
     owner  = "gohugoio";
diff --git a/pkgs/applications/misc/mqtt-bench/default.nix b/pkgs/applications/misc/mqtt-bench/default.nix
index eea166d8df75..5b777491e04c 100644
--- a/pkgs/applications/misc/mqtt-bench/default.nix
+++ b/pkgs/applications/misc/mqtt-bench/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "0.3.0";
   rev = "v${version}";
 
-  goPackagePath = "github.com/takanorig/mqtt-bench";
 
   src = fetchFromGitHub {
     inherit rev;
diff --git a/pkgs/applications/misc/overmind/default.nix b/pkgs/applications/misc/overmind/default.nix
index d7f601b50cd8..b88e019c734e 100644
--- a/pkgs/applications/misc/overmind/default.nix
+++ b/pkgs/applications/misc/overmind/default.nix
@@ -3,7 +3,6 @@
 buildGoPackage rec {
   name = "overmind-${version}";
   version = "1.2.1";
-  goPackagePath = "github.com/DarthSim/overmind";
 
   nativeBuildInputs = [ makeWrapper ];
 
diff --git a/pkgs/applications/misc/syncthing-tray/default.nix b/pkgs/applications/misc/syncthing-tray/default.nix
index f16a0d29c40d..c4ff7aadd8b3 100644
--- a/pkgs/applications/misc/syncthing-tray/default.nix
+++ b/pkgs/applications/misc/syncthing-tray/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "syncthing-tray-${version}";
   version = "0.7";
 
-  goPackagePath = "github.com/alex2108/syncthing-tray";
 
   src = fetchFromGitHub {
     owner = "alex2108";
diff --git a/pkgs/applications/misc/terminal-parrot/default.nix b/pkgs/applications/misc/terminal-parrot/default.nix
index a34c5e4766ac..9368aad2d854 100644
--- a/pkgs/applications/misc/terminal-parrot/default.nix
+++ b/pkgs/applications/misc/terminal-parrot/default.nix
@@ -3,7 +3,6 @@
 buildGoPackage rec {
     name = "terminal-parrot-1.1.0";
     version = "1.1.0";
-    goPackagePath = "github.com/jmhobbs/terminal-parrot";
 
     src = fetchFromGitHub {
         owner = "jmhobbs";
diff --git a/pkgs/applications/misc/todolist/default.nix b/pkgs/applications/misc/todolist/default.nix
index 122567de2e1e..0914e7a620e8 100644
--- a/pkgs/applications/misc/todolist/default.nix
+++ b/pkgs/applications/misc/todolist/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "todolist-${version}";
   version = "v0.8.1";
 
-  goPackagePath = "github.com/gammons/todolist";
 
   src = fetchFromGitHub {
     owner = "gammons";
diff --git a/pkgs/applications/misc/wtf/default.nix b/pkgs/applications/misc/wtf/default.nix
index a01cef9227bf..ec341c9e7757 100644
--- a/pkgs/applications/misc/wtf/default.nix
+++ b/pkgs/applications/misc/wtf/default.nix
@@ -7,7 +7,6 @@ buildGoPackage rec {
   name = "wtf-${version}";
   version = "0.4.0";
 
-  goPackagePath = "github.com/senorprogrammer/wtf";
 
   src = fetchFromGitHub {
     owner = "senorprogrammer";
diff --git a/pkgs/applications/networking/c14/default.nix b/pkgs/applications/networking/c14/default.nix
index 242abc2ece79..3a421452c3b3 100644
--- a/pkgs/applications/networking/c14/default.nix
+++ b/pkgs/applications/networking/c14/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "c14-cli-${version}";
   version = "0.3";
 
-  goPackagePath = "github.com/online-net/c14-cli";
 
   src = fetchFromGitHub {
     owner = "online-net";
diff --git a/pkgs/applications/networking/cloudflared/default.nix b/pkgs/applications/networking/cloudflared/default.nix
index fd047147e01a..541dc0ade330 100644
--- a/pkgs/applications/networking/cloudflared/default.nix
+++ b/pkgs/applications/networking/cloudflared/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name    = "cloudflared-${version}";
   version = "2018.10.3";
 
-  goPackagePath = "github.com/cloudflare/cloudflared";
 
   src = fetchFromGitHub {
     owner  = "cloudflare";
diff --git a/pkgs/applications/networking/cluster/docker-machine/xhyve.nix b/pkgs/applications/networking/cluster/docker-machine/xhyve.nix
index 6b0440eb84ae..7f6ac1716ff1 100644
--- a/pkgs/applications/networking/cluster/docker-machine/xhyve.nix
+++ b/pkgs/applications/networking/cluster/docker-machine/xhyve.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "docker-machine-xhyve-${version}";
   version = "0.3.3";
 
-  goPackagePath = "github.com/zchee/docker-machine-driver-xhyve";
   goDeps = ./xhyve-deps.nix;
 
   src = fetchFromGitHub {
diff --git a/pkgs/applications/networking/cluster/helmfile/default.nix b/pkgs/applications/networking/cluster/helmfile/default.nix
index 73ec998ed8e8..b1c06c9516dd 100644
--- a/pkgs/applications/networking/cluster/helmfile/default.nix
+++ b/pkgs/applications/networking/cluster/helmfile/default.nix
@@ -12,7 +12,6 @@ buildGoPackage {
     sha256 = "02ir10070rpayv9s53anldwjy5ggl268shgf085d188wl6vshaiv";
   };
 
-  goPackagePath = "github.com/roboll/helmfile";
 
   nativeBuildInputs = [ makeWrapper ];
 
diff --git a/pkgs/applications/networking/cluster/heptio-ark/default.nix b/pkgs/applications/networking/cluster/heptio-ark/default.nix
index 6a83ac34f3f9..a04fd273ebb3 100644
--- a/pkgs/applications/networking/cluster/heptio-ark/default.nix
+++ b/pkgs/applications/networking/cluster/heptio-ark/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "heptio-ark-${version}";
   version = "0.9.6";
 
-  goPackagePath = "github.com/heptio/ark";
 
   src = fetchFromGitHub {
     rev = "v${version}";
diff --git a/pkgs/applications/networking/cluster/hetzner-kube/default.nix b/pkgs/applications/networking/cluster/hetzner-kube/default.nix
index fe2420a719d5..4e31556105f6 100644
--- a/pkgs/applications/networking/cluster/hetzner-kube/default.nix
+++ b/pkgs/applications/networking/cluster/hetzner-kube/default.nix
@@ -12,7 +12,6 @@ buildGoPackage {
     sha256 = "1xldh1ca8ym8cg3w5cxizmhqxwi5kmiin28f320mxdr28fzljc2w";
   };
 
-  goPackagePath = "github.com/xetys/hetzner-kube";
 
   meta = {
     description = "A CLI tool for provisioning Kubernetes clusters on Hetzner Cloud";
diff --git a/pkgs/applications/networking/cluster/kompose/default.nix b/pkgs/applications/networking/cluster/kompose/default.nix
index d6e703f79d05..7c8d0f214e74 100644
--- a/pkgs/applications/networking/cluster/kompose/default.nix
+++ b/pkgs/applications/networking/cluster/kompose/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "kompose-${version}";
   version = "1.9.0";
 
-  goPackagePath = "github.com/kubernetes/kompose";
 
   src = fetchFromGitHub {
     rev = "v${version}";
diff --git a/pkgs/applications/networking/cluster/kontemplate/default.nix b/pkgs/applications/networking/cluster/kontemplate/default.nix
index 1e03efddc062..76be4d2b77c8 100644
--- a/pkgs/applications/networking/cluster/kontemplate/default.nix
+++ b/pkgs/applications/networking/cluster/kontemplate/default.nix
@@ -3,7 +3,6 @@
 buildGoPackage rec {
   name          = "kontemplate-${version}";
   version       = "1.7.0";
-  goPackagePath = "github.com/tazjin/kontemplate";
   goDeps        = ./deps.nix;
 
   src = fetchFromGitHub {
diff --git a/pkgs/applications/networking/cluster/ksonnet/default.nix b/pkgs/applications/networking/cluster/ksonnet/default.nix
index b8bce9315237..ae832b035a1e 100644
--- a/pkgs/applications/networking/cluster/ksonnet/default.nix
+++ b/pkgs/applications/networking/cluster/ksonnet/default.nix
@@ -11,7 +11,6 @@ buildGoPackage rec {
     sha256 = "0z7gkgcsiclm72bznmzv5jcgx5rblndcsiqc0r2mwhxhmv19bs04";
   };
 
-  goPackagePath = "github.com/ksonnet/ksonnet";
 
   meta = {
     description = "A CLI-supported framework that streamlines writing and deployment of Kubernetes configurations to multiple clusters";
diff --git a/pkgs/applications/networking/cluster/kubecfg/default.nix b/pkgs/applications/networking/cluster/kubecfg/default.nix
index 73a28325f52d..832437bd823e 100644
--- a/pkgs/applications/networking/cluster/kubecfg/default.nix
+++ b/pkgs/applications/networking/cluster/kubecfg/default.nix
@@ -12,7 +12,6 @@ buildGoPackage {
     sha256 = "12kv1p707kdxjx5l8rcikd1gjwp5xjxdmmyvlpnvyagrphgrwpsf";
   };
 
-  goPackagePath = "github.com/ksonnet/kubecfg";
 
   meta = {
     description = "A tool for managing Kubernetes resources as code";
diff --git a/pkgs/applications/networking/cluster/kubeval/default.nix b/pkgs/applications/networking/cluster/kubeval/default.nix
index 55a827f9cf92..f28ca75fc8f6 100644
--- a/pkgs/applications/networking/cluster/kubeval/default.nix
+++ b/pkgs/applications/networking/cluster/kubeval/default.nix
@@ -25,7 +25,6 @@ buildGoPackage rec {
   name = "kubeval-${version}";
   version = "0.7.3";
 
-  goPackagePath = "github.com/garethr/kubeval";
   src = fetchFromGitHub {
     owner = "garethr";
     repo = "kubeval";
diff --git a/pkgs/applications/networking/cluster/nomad/default.nix b/pkgs/applications/networking/cluster/nomad/default.nix
index 5810951f095b..47106a2ddd79 100644
--- a/pkgs/applications/networking/cluster/nomad/default.nix
+++ b/pkgs/applications/networking/cluster/nomad/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "0.8.6";
   rev = "v${version}";
 
-  goPackagePath = "github.com/hashicorp/nomad";
   subPackages = [ "." ];
 
   src = fetchFromGitHub {
diff --git a/pkgs/applications/networking/cluster/pachyderm/default.nix b/pkgs/applications/networking/cluster/pachyderm/default.nix
index c276c2e752fd..9c4ceb3c245c 100644
--- a/pkgs/applications/networking/cluster/pachyderm/default.nix
+++ b/pkgs/applications/networking/cluster/pachyderm/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "1.4.6";
   rev = "v${version}";
 
-  goPackagePath = "github.com/pachyderm/pachyderm";
   subPackages = [ "src/server/cmd/pachctl" ];
 
   src = fetchFromGitHub {
diff --git a/pkgs/applications/networking/cluster/stern/default.nix b/pkgs/applications/networking/cluster/stern/default.nix
index bb0f3229ea5e..1e2288d9fa55 100644
--- a/pkgs/applications/networking/cluster/stern/default.nix
+++ b/pkgs/applications/networking/cluster/stern/default.nix
@@ -6,7 +6,6 @@ buildGoPackage rec {
   name = "stern-${version}";
   version = "1.10.0";
 
-  goPackagePath = "github.com/wercker/stern";
 
   src = fetchFromGitHub {
     owner = "wercker";
diff --git a/pkgs/applications/networking/cluster/terraform-docs/default.nix b/pkgs/applications/networking/cluster/terraform-docs/default.nix
index 708b59fce243..feb822680a67 100644
--- a/pkgs/applications/networking/cluster/terraform-docs/default.nix
+++ b/pkgs/applications/networking/cluster/terraform-docs/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   pname = "terraform-docs";
   version = "0.5.0";
 
-  goPackagePath = "github.com/segmentio/${pname}";
 
   src = fetchFromGitHub {
     owner  = "segmentio";
diff --git a/pkgs/applications/networking/cluster/terraform-inventory/default.nix b/pkgs/applications/networking/cluster/terraform-inventory/default.nix
index dd4a36807ea1..bcb5f1de8796 100644
--- a/pkgs/applications/networking/cluster/terraform-inventory/default.nix
+++ b/pkgs/applications/networking/cluster/terraform-inventory/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "0.7-pre";
   rev = "v${version}";
 
-  goPackagePath = "github.com/adammck/terraform-inventory";
 
   subPackages = [ "./" ];
 
diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
index 702a7cb7eb1e..fc1ffccc2219 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/default.nix
+++ b/pkgs/applications/networking/cluster/terraform-providers/default.nix
@@ -10,7 +10,6 @@ let
     buildGoPackage rec {
       inherit (data) owner repo version sha256;
       name = "${repo}-${version}";
-      goPackagePath = "github.com/${owner}/${repo}";
       src = fetchFromGitHub {
         inherit owner repo sha256;
         rev = "v${version}";
diff --git a/pkgs/applications/networking/cluster/terraform-providers/gandi/default.nix b/pkgs/applications/networking/cluster/terraform-providers/gandi/default.nix
index 291698f3065f..0d480f079a36 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/gandi/default.nix
+++ b/pkgs/applications/networking/cluster/terraform-providers/gandi/default.nix
@@ -3,7 +3,6 @@ buildGoPackage rec {
   name = "terraform-provider-gandi-${version}";
   version = "1.0.0";
 
-  goPackagePath = "github.com/tiramiseb/terraform-provider-gandi";
   goDeps = ./deps.nix;
 
   src = fetchFromGitHub {
diff --git a/pkgs/applications/networking/cluster/terraform-providers/ibm/default.nix b/pkgs/applications/networking/cluster/terraform-providers/ibm/default.nix
index fddf13795f3e..d28b59f45bf4 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/ibm/default.nix
+++ b/pkgs/applications/networking/cluster/terraform-providers/ibm/default.nix
@@ -14,7 +14,6 @@ buildGoPackage rec {
   name = "terraform-provider-ibm-${version}";
   version = "0.11.1";
 
-  goPackagePath = "github.com/terraform-providers/terraform-provider-ibm";
   subPackages = [ "./" ];
 
   src = fetchFromGitHub {
diff --git a/pkgs/applications/networking/cluster/terraform-providers/libvirt/default.nix b/pkgs/applications/networking/cluster/terraform-providers/libvirt/default.nix
index d24a5780315d..7ffa4e2b63c6 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/libvirt/default.nix
+++ b/pkgs/applications/networking/cluster/terraform-providers/libvirt/default.nix
@@ -21,7 +21,6 @@ buildGoPackage rec {
   name = "terraform-provider-libvirt-${version}";
   version = "0.4";
 
-  goPackagePath = "github.com/dmacvicar/terraform-provider-libvirt";
 
   src = fetchFromGitHub {
     owner = "dmacvicar";
diff --git a/pkgs/applications/networking/cluster/terragrunt/default.nix b/pkgs/applications/networking/cluster/terragrunt/default.nix
index 56c30df37c5b..88b7eff91daf 100644
--- a/pkgs/applications/networking/cluster/terragrunt/default.nix
+++ b/pkgs/applications/networking/cluster/terragrunt/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "terragrunt-${version}";
   version = "0.17.4";
 
-  goPackagePath = "github.com/gruntwork-io/terragrunt";
 
   src = fetchFromGitHub {
     owner  = "gruntwork-io";
diff --git a/pkgs/applications/networking/drive/default.nix b/pkgs/applications/networking/drive/default.nix
index 113d6a2e5f46..32743d46a841 100644
--- a/pkgs/applications/networking/drive/default.nix
+++ b/pkgs/applications/networking/drive/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "drive-${version}";
   version = "0.3.8.1";
 
-  goPackagePath = "github.com/odeke-em/drive";
   subPackages = [ "cmd/drive" ];
 
   src = fetchFromGitHub {
diff --git a/pkgs/applications/networking/gdrive/default.nix b/pkgs/applications/networking/gdrive/default.nix
index f39fac2605a4..8a118c759b25 100644
--- a/pkgs/applications/networking/gdrive/default.nix
+++ b/pkgs/applications/networking/gdrive/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "2.1.0";
   rev     = "${version}";
 
-  goPackagePath = "github.com/prasmussen/gdrive";
 
   src = fetchFromGitHub {
     owner  = "prasmussen";
diff --git a/pkgs/applications/networking/instant-messengers/coyim/default.nix b/pkgs/applications/networking/instant-messengers/coyim/default.nix
index 1e88456e6b24..7e4793c2c636 100644
--- a/pkgs/applications/networking/instant-messengers/coyim/default.nix
+++ b/pkgs/applications/networking/instant-messengers/coyim/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   name = "coyim-${version}";
   version = "0.3.7_1";
 
-  goPackagePath = "github.com/twstrike/coyim";
 
   src = fetchFromGitHub {
     owner = "twstrike";
diff --git a/pkgs/applications/networking/instant-messengers/slack-term/default.nix b/pkgs/applications/networking/instant-messengers/slack-term/default.nix
index 79464f54232c..e5d6960437ea 100644
--- a/pkgs/applications/networking/instant-messengers/slack-term/default.nix
+++ b/pkgs/applications/networking/instant-messengers/slack-term/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   name = "slack-term-${version}";
   version = "0.4.1";
 
-  goPackagePath = "github.com/erroneousboat/slack-term";
 
   src = fetchFromGitHub {
     owner = "erroneousboat";
diff --git a/pkgs/applications/networking/instant-messengers/xmpp-client/default.nix b/pkgs/applications/networking/instant-messengers/xmpp-client/default.nix
index 980d21572cc0..64989c251815 100644
--- a/pkgs/applications/networking/instant-messengers/xmpp-client/default.nix
+++ b/pkgs/applications/networking/instant-messengers/xmpp-client/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "20160916-${stdenv.lib.strings.substring 0 7 rev}";
   rev = "abbf9020393e8caae3e8996a16ce48446e31cf0e";
 
-  goPackagePath = "github.com/agl/xmpp-client";
 
   src = fetchFromGitHub {
     owner = "agl";
diff --git a/pkgs/applications/networking/ipfs-migrator/default.nix b/pkgs/applications/networking/ipfs-migrator/default.nix
index f070c5109376..647f0d34de1f 100644
--- a/pkgs/applications/networking/ipfs-migrator/default.nix
+++ b/pkgs/applications/networking/ipfs-migrator/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "ipfs-migrator-${version}";
   version = "7";
 
-  goPackagePath = "github.com/ipfs/fs-repo-migrations";
 
   goDeps = ./deps.nix;
 
diff --git a/pkgs/applications/networking/ipfs/default.nix b/pkgs/applications/networking/ipfs/default.nix
index 08b5ca077af6..d524a3eef555 100644
--- a/pkgs/applications/networking/ipfs/default.nix
+++ b/pkgs/applications/networking/ipfs/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "0.4.18";
   rev = "v${version}";
 
-  goPackagePath = "github.com/ipfs/go-ipfs";
 
   extraSrcPaths = [
     (fetchgx {
diff --git a/pkgs/applications/networking/ipget/default.nix b/pkgs/applications/networking/ipget/default.nix
index 23c9d7df8120..543919e6caae 100644
--- a/pkgs/applications/networking/ipget/default.nix
+++ b/pkgs/applications/networking/ipget/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "0.2.5";
   rev = "v${version}";
 
-  goPackagePath = "github.com/ipfs/ipget";
   
   extraSrcPaths = [
     (fetchgx {
diff --git a/pkgs/applications/networking/sync/desync/default.nix b/pkgs/applications/networking/sync/desync/default.nix
index 6dcd451533ae..f8a4ad946180 100644
--- a/pkgs/applications/networking/sync/desync/default.nix
+++ b/pkgs/applications/networking/sync/desync/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "0.4.0";
   rev = "v${version}";
 
-  goPackagePath = "github.com/folbricht/desync";
 
   src = fetchFromGitHub {
     inherit rev;
diff --git a/pkgs/applications/networking/sync/rclone/default.nix b/pkgs/applications/networking/sync/rclone/default.nix
index af01b89dc764..61240cff4cc4 100644
--- a/pkgs/applications/networking/sync/rclone/default.nix
+++ b/pkgs/applications/networking/sync/rclone/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "rclone-${version}";
   version = "1.45";
 
-  goPackagePath = "github.com/ncw/rclone";
   subPackages = [ "." ];
 
   src = fetchFromGitHub {
diff --git a/pkgs/applications/version-management/git-and-tools/ghq/default.nix b/pkgs/applications/version-management/git-and-tools/ghq/default.nix
index 84a441641dfa..132c751474bd 100644
--- a/pkgs/applications/version-management/git-and-tools/ghq/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/ghq/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "ghq-${version}";
   version = "0.8.0";
 
-  goPackagePath = "github.com/motemen/ghq";
 
   src = fetchFromGitHub {
     owner = "motemen";
diff --git a/pkgs/applications/version-management/git-and-tools/git-appraise/default.nix b/pkgs/applications/version-management/git-and-tools/git-appraise/default.nix
index 185ed38b5db0..c25467bd23ec 100644
--- a/pkgs/applications/version-management/git-and-tools/git-appraise/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git-appraise/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "2018-02-26";
   rev = "2414523905939525559e4b2498c5597f86193b61";
 
-  goPackagePath = "github.com/google/git-appraise";
 
   src = fetchFromGitHub {
     inherit rev;
diff --git a/pkgs/applications/version-management/git-and-tools/lab/default.nix b/pkgs/applications/version-management/git-and-tools/lab/default.nix
index f2d1f1d85568..7880f3aed773 100644
--- a/pkgs/applications/version-management/git-and-tools/lab/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/lab/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "lab-${version}";
   version = "0.14.0";
 
-  goPackagePath = "github.com/zaquestion/lab";
 
   src = fetchFromGitHub {
     owner = "zaquestion";
diff --git a/pkgs/applications/version-management/git-lfs/1.nix b/pkgs/applications/version-management/git-lfs/1.nix
index 3cde046a2adf..60449269d250 100644
--- a/pkgs/applications/version-management/git-lfs/1.nix
+++ b/pkgs/applications/version-management/git-lfs/1.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "1.5.6";
   rev = "0d02fb7d9a1c599bbf8c55e146e2845a908e04e0";
   
-  goPackagePath = "github.com/git-lfs/git-lfs";
 
   src = fetchFromGitHub {
     inherit rev;
diff --git a/pkgs/applications/version-management/git-lfs/default.nix b/pkgs/applications/version-management/git-lfs/default.nix
index 67c07072d41f..8589062c0ff3 100644
--- a/pkgs/applications/version-management/git-lfs/default.nix
+++ b/pkgs/applications/version-management/git-lfs/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "git-lfs-${version}";
   version = "2.5.2";
 
-  goPackagePath = "github.com/git-lfs/git-lfs";
 
   src = fetchFromGitHub {
     rev = "v${version}";
diff --git a/pkgs/applications/version-management/git-sizer/default.nix b/pkgs/applications/version-management/git-sizer/default.nix
index 9c5ab20d364f..18915a42e201 100644
--- a/pkgs/applications/version-management/git-sizer/default.nix
+++ b/pkgs/applications/version-management/git-sizer/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   name = "${pname}-${version}";
   version = "1.0.0";
 
-  goPackagePath = "github.com/github/git-sizer";
 
   src = fetchFromGitHub {
     owner = "github";
diff --git a/pkgs/applications/version-management/gogs/default.nix b/pkgs/applications/version-management/gogs/default.nix
index 56e411368961..df32713bf05d 100644
--- a/pkgs/applications/version-management/gogs/default.nix
+++ b/pkgs/applications/version-management/gogs/default.nix
@@ -37,7 +37,6 @@ buildGoPackage rec {
       --prefix PATH : ${makeBinPath [ bash git gzip openssh ]}
   '';
 
-  goPackagePath = "github.com/gogs/gogs";
 
   meta = {
     description = "A painless self-hosted Git service";
diff --git a/pkgs/applications/virtualization/docker/distribution.nix b/pkgs/applications/virtualization/docker/distribution.nix
index 0af9abc852ef..608c1f0cf6e9 100644
--- a/pkgs/applications/virtualization/docker/distribution.nix
+++ b/pkgs/applications/virtualization/docker/distribution.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "2.6.2";
   rev = "v${version}";
 
-  goPackagePath = "github.com/docker/distribution";
 
   src = fetchFromGitHub {
     owner = "docker";
diff --git a/pkgs/applications/virtualization/docker/proxy.nix b/pkgs/applications/virtualization/docker/proxy.nix
index 8b7021f7dbb8..c068089de47c 100644
--- a/pkgs/applications/virtualization/docker/proxy.nix
+++ b/pkgs/applications/virtualization/docker/proxy.nix
@@ -11,7 +11,6 @@ buildGoPackage rec {
     sha256 = "1ng577k11cyv207bp0vaz5jjfcn2igd6w95zn4izcq1nldzp5935";
   };
 
-  goPackagePath = "github.com/docker/libnetwork";
 
   goDeps = null;
 
diff --git a/pkgs/applications/virtualization/ecs-agent/default.nix b/pkgs/applications/virtualization/ecs-agent/default.nix
index 711838b29447..61327402d14e 100644
--- a/pkgs/applications/virtualization/ecs-agent/default.nix
+++ b/pkgs/applications/virtualization/ecs-agent/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   pname   = "amazon-ecs-agent";
   version = "1.18.0";
 
-  goPackagePath = "github.com/aws/${pname}";
   subPackages   = [ "agent" ];
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/interpreters/joker/default.nix b/pkgs/development/interpreters/joker/default.nix
index 21a7cfba4064..21f8ddf79ccf 100644
--- a/pkgs/development/interpreters/joker/default.nix
+++ b/pkgs/development/interpreters/joker/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "joker-${version}";
   version = "0.10.1";
 
-  goPackagePath = "github.com/candid82/joker";
 
   src = fetchFromGitHub {
     rev = "v${version}";
diff --git a/pkgs/development/tools/asmfmt/default.nix b/pkgs/development/tools/asmfmt/default.nix
index d2cb7e807b58..f93dc7741d21 100644
--- a/pkgs/development/tools/asmfmt/default.nix
+++ b/pkgs/development/tools/asmfmt/default.nix
@@ -8,7 +8,6 @@ buildGoPackage rec {
   name = "asmfmt-${version}";
   version = "1.1";
 
-  goPackagePath = "github.com/klauspost/asmfmt";
 
   src = fetchFromGitHub {
     owner = "klauspost";
diff --git a/pkgs/development/tools/azcopy/default.nix b/pkgs/development/tools/azcopy/default.nix
index 2089142a1deb..9d3a890edd59 100644
--- a/pkgs/development/tools/azcopy/default.nix
+++ b/pkgs/development/tools/azcopy/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "azure-storage-azcopy-${version}";
   version = "10.0.1-pre";
   revision = "10.0.1";
-  goPackagePath = "github.com/Azure/azure-storage-azcopy";
 
   goDeps= ./deps.nix;
 
diff --git a/pkgs/development/tools/build-managers/bazel/buildtools/default.nix b/pkgs/development/tools/build-managers/bazel/buildtools/default.nix
index d7bed13ec9d9..aa5f26fcc930 100644
--- a/pkgs/development/tools/build-managers/bazel/buildtools/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/buildtools/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "bazel-buildtools-unstable-${version}";
   version = "2018-10-11";
 
-  goPackagePath = "github.com/bazelbuild/buildtools";
 
   src = fetchFromGitHub {
     owner = "bazelbuild";
diff --git a/pkgs/development/tools/build-managers/mage/default.nix b/pkgs/development/tools/build-managers/mage/default.nix
index bce8dedbf58a..e115f62eee52 100644
--- a/pkgs/development/tools/build-managers/mage/default.nix
+++ b/pkgs/development/tools/build-managers/mage/default.nix
@@ -6,7 +6,6 @@ buildGoPackage rec {
   name = "mage-${version}";
   version = "1.7.1";
 
-  goPackagePath = "github.com/magefile/mage";
   subPackages = [ "." ];
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/tools/compile-daemon/default.nix b/pkgs/development/tools/compile-daemon/default.nix
index db7df2af7009..6bb080cd05d5 100644
--- a/pkgs/development/tools/compile-daemon/default.nix
+++ b/pkgs/development/tools/compile-daemon/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "2017-03-08";
   rev = "d447e567232bcb84cedd3b2be012c7127f31f469";
 
-  goPackagePath = "github.com/githubnemo/CompileDaemon";
 
   src = fetchFromGitHub {
     owner = "githubnemo";
diff --git a/pkgs/development/tools/continuous-integration/drone-cli/default.nix b/pkgs/development/tools/continuous-integration/drone-cli/default.nix
index 4a4708df32dd..49b8a86cd7da 100644
--- a/pkgs/development/tools/continuous-integration/drone-cli/default.nix
+++ b/pkgs/development/tools/continuous-integration/drone-cli/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   name = "drone-cli-${version}";
   version = "0.8.6";
   revision = "v${version}";
-  goPackagePath = "github.com/drone/drone-cli";
 
   goDeps= ./deps.nix;
 
diff --git a/pkgs/development/tools/continuous-integration/drone/default.nix b/pkgs/development/tools/continuous-integration/drone/default.nix
index 81dbc54cece0..6173082d7c0d 100644
--- a/pkgs/development/tools/continuous-integration/drone/default.nix
+++ b/pkgs/development/tools/continuous-integration/drone/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "drone.io-${version}";
   version = "0.8.6-20180727-${stdenv.lib.strings.substring 0 7 revision}";
   revision = "c48150767c2700d35dcc29b110a81c8b5969175e";
-  goPackagePath = "github.com/drone/drone";
 
   # These dependencies pulled (in `drone` buildprocess) via Makefile,
   # so I extracted them here, all revisions pinned by same date, as ${version}
diff --git a/pkgs/development/tools/corgi/default.nix b/pkgs/development/tools/corgi/default.nix
index b7772dd659fa..e5f46abc9053 100644
--- a/pkgs/development/tools/corgi/default.nix
+++ b/pkgs/development/tools/corgi/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "corgi-${rev}";
   rev = "v0.2.4";
 
-  goPackagePath = "github.com/DrakeW/corgi";
 
   src = fetchFromGitHub {
     inherit rev;
diff --git a/pkgs/development/tools/database/dbmate/default.nix b/pkgs/development/tools/database/dbmate/default.nix
index 14fcc3f8607c..bbb62a34883b 100644
--- a/pkgs/development/tools/database/dbmate/default.nix
+++ b/pkgs/development/tools/database/dbmate/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "dbmate-${version}";
   version = "1.4.1";
 
-  goPackagePath = "github.com/amacneil/dbmate";
 
   src = fetchFromGitHub {
     owner = "amacneil";
diff --git a/pkgs/development/tools/deadcode/default.nix b/pkgs/development/tools/deadcode/default.nix
index fbed4e905cfc..d9650bf8e906 100644
--- a/pkgs/development/tools/deadcode/default.nix
+++ b/pkgs/development/tools/deadcode/default.nix
@@ -10,7 +10,6 @@ buildGoPackage rec {
   version = "2016-07-24";
   rev = "210d2dc333e90c7e3eedf4f2242507a8e83ed4ab";
 
-  goPackagePath = "github.com/tsenart/deadcode";
   excludedPackages = "\\(cmd/fillswitch/test-fixtures\\)";
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/tools/delve/default.nix b/pkgs/development/tools/delve/default.nix
index 6ddc778c95c4..bf50032107db 100644
--- a/pkgs/development/tools/delve/default.nix
+++ b/pkgs/development/tools/delve/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "delve-${version}";
   version = "1.1.0";
 
-  goPackagePath = "github.com/derekparker/delve";
   excludedPackages = "\\(_fixtures\\|scripts\\|service/test\\)";
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/tools/dep/default.nix b/pkgs/development/tools/dep/default.nix
index 283193a485cd..808283029f77 100644
--- a/pkgs/development/tools/dep/default.nix
+++ b/pkgs/development/tools/dep/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "0.5.0";
   rev = "v${version}";
 
-  goPackagePath = "github.com/golang/dep";
   subPackages = [ "cmd/dep" ];
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/tools/dep2nix/default.nix b/pkgs/development/tools/dep2nix/default.nix
index e7033c44dd49..6197bfa6be20 100644
--- a/pkgs/development/tools/dep2nix/default.nix
+++ b/pkgs/development/tools/dep2nix/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   name = "dep2nix-${version}";
   version = "0.0.2";
 
-  goPackagePath = "github.com/nixcloud/dep2nix";
 
   src = fetchFromGitHub {
     owner = "nixcloud";
diff --git a/pkgs/development/tools/easyjson/default.nix b/pkgs/development/tools/easyjson/default.nix
index ed650f37698a..4896ecf5a4c4 100644
--- a/pkgs/development/tools/easyjson/default.nix
+++ b/pkgs/development/tools/easyjson/default.nix
@@ -3,7 +3,6 @@
 buildGoPackage rec {
   name = "easyjson-unstable-${version}";
   version = "2018-08-23";
-  goPackagePath = "github.com/mailru/easyjson";
   goDeps = ./deps.nix;
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/tools/ejson/default.nix b/pkgs/development/tools/ejson/default.nix
index 80129f318e39..16e8d5e4c8ab 100644
--- a/pkgs/development/tools/ejson/default.nix
+++ b/pkgs/development/tools/ejson/default.nix
@@ -13,7 +13,6 @@ in buildGoPackage rec {
 
   nativeBuildInputs = [ gems ];
 
-  goPackagePath = "github.com/Shopify/ejson";
   subPackages = [ "cmd/ejson" ];
 
   goDeps = ./deps.nix;
diff --git a/pkgs/development/tools/errcheck/default.nix b/pkgs/development/tools/errcheck/default.nix
index 1ce49a4cbb9d..0f4f24e99ffd 100644
--- a/pkgs/development/tools/errcheck/default.nix
+++ b/pkgs/development/tools/errcheck/default.nix
@@ -7,7 +7,6 @@ buildGoPackage rec {
   name = "errcheck-${version}";
   version = "1.1.0";
 
-  goPackagePath = "github.com/kisielk/errcheck";
   excludedPackages = "\\(testdata\\)";
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/tools/gauge/default.nix b/pkgs/development/tools/gauge/default.nix
index 82a7b4b0e276..59cc53e53c01 100644
--- a/pkgs/development/tools/gauge/default.nix
+++ b/pkgs/development/tools/gauge/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "gauge-${version}";
   version = "1.0.3";
 
-  goPackagePath = "github.com/getgauge/gauge";
   excludedPackages = ''\(build\|man\)'';
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/tools/gdm/default.nix b/pkgs/development/tools/gdm/default.nix
index 35328fdf66cf..096f37ab48ac 100644
--- a/pkgs/development/tools/gdm/default.nix
+++ b/pkgs/development/tools/gdm/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "gdm-${version}";
   version = "1.4";
 
-  goPackagePath = "github.com/sparrc/gdm";
 
   src = fetchFromGitHub {
     owner = "sparrc";
diff --git a/pkgs/development/tools/glide/default.nix b/pkgs/development/tools/glide/default.nix
index bd83a63e5d66..96fbe3338bcd 100644
--- a/pkgs/development/tools/glide/default.nix
+++ b/pkgs/development/tools/glide/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "glide-${version}";
   version = "0.12.3";
 
-  goPackagePath = "github.com/Masterminds/glide";
 
    buildFlagsArray = ''
    -ldflags=
diff --git a/pkgs/development/tools/gllvm/default.nix b/pkgs/development/tools/gllvm/default.nix
index b581e71129ca..c136d6e578ee 100644
--- a/pkgs/development/tools/gllvm/default.nix
+++ b/pkgs/development/tools/gllvm/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "gllvm-${version}";
   version = "1.2.3";
 
-  goPackagePath = "github.com/SRI-CSL/gllvm";
 
   src = fetchFromGitHub {
     owner = "SRI-CSL";
diff --git a/pkgs/development/tools/glock/default.nix b/pkgs/development/tools/glock/default.nix
index 35f7a2bfdea1..4dab897b7263 100644
--- a/pkgs/development/tools/glock/default.nix
+++ b/pkgs/development/tools/glock/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "20160816-${stdenv.lib.strings.substring 0 7 rev}";
   rev = "b8c84ff5ade15a6238ca61c20d3afc70d2e41276";
 
-  goPackagePath = "github.com/robfig/glock";
 
   src = fetchFromGitHub {
     inherit rev;
diff --git a/pkgs/development/tools/go-bindata-assetfs/default.nix b/pkgs/development/tools/go-bindata-assetfs/default.nix
index 249fc21cdfe4..0ecbef164ce6 100644
--- a/pkgs/development/tools/go-bindata-assetfs/default.nix
+++ b/pkgs/development/tools/go-bindata-assetfs/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "go-bindata-assetfs-${version}";
   version = "20160814-${rev}";
   rev = "e1a2a7e";
-  goPackagePath = "github.com/elazarl/go-bindata-assetfs";
 
   src = fetchFromGitHub {
     inherit rev;
diff --git a/pkgs/development/tools/go-junit-report/default.nix b/pkgs/development/tools/go-junit-report/default.nix
index 5e1a69a16929..f51b4ce55039 100644
--- a/pkgs/development/tools/go-junit-report/default.nix
+++ b/pkgs/development/tools/go-junit-report/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "2018-06-14";
   rev = "385fac0ced9acaae6dc5b39144194008ded00697";
 
-  goPackagePath = "github.com/jstemmer/go-junit-report";
 
   src = fetchFromGitHub {
     inherit rev;
diff --git a/pkgs/development/tools/go-langserver/default.nix b/pkgs/development/tools/go-langserver/default.nix
index 84efaf2a4b63..04b42387f892 100644
--- a/pkgs/development/tools/go-langserver/default.nix
+++ b/pkgs/development/tools/go-langserver/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "unstable-2018-03-05";
   rev = "5d7a5dd74738978d635f709669241f164c120ebd";
 
-  goPackagePath = "github.com/sourcegraph/go-langserver";
   subPackages = [ "." ];
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/tools/go-motion/default.nix b/pkgs/development/tools/go-motion/default.nix
index 62e276f2f423..f222601992c9 100644
--- a/pkgs/development/tools/go-motion/default.nix
+++ b/pkgs/development/tools/go-motion/default.nix
@@ -8,7 +8,6 @@ buildGoPackage rec {
   version = "2018-04-09";
   rev = "218875ebe23806e7af82f3b5b14bb3355534f679";
 
-  goPackagePath = "github.com/fatih/motion";
   excludedPackages = ''testdata'';
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/tools/go-outline/default.nix b/pkgs/development/tools/go-outline/default.nix
index 5e1cd03e0af5..d08569389545 100644
--- a/pkgs/development/tools/go-outline/default.nix
+++ b/pkgs/development/tools/go-outline/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "unstable-2017-08-04";
   rev = "9e9d089bb61a5ce4f8e0c8d8dc5b4e41b0e02a48";
 
-  goPackagePath = "github.com/ramya-rao-a/go-outline";
   goDeps = ./deps.nix;
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/tools/go-protobuf/default.nix b/pkgs/development/tools/go-protobuf/default.nix
index 361fc74c729b..68949933445b 100644
--- a/pkgs/development/tools/go-protobuf/default.nix
+++ b/pkgs/development/tools/go-protobuf/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "2018-01-04";
   rev = "1e59b77b52bf8e4b449a57e6f79f21226d571845";
 
-  goPackagePath = "github.com/golang/protobuf";
 
   src = fetchFromGitHub {
     inherit rev;
diff --git a/pkgs/development/tools/go-symbols/default.nix b/pkgs/development/tools/go-symbols/default.nix
index 07cd267b0e9e..71f2fc608b9e 100644
--- a/pkgs/development/tools/go-symbols/default.nix
+++ b/pkgs/development/tools/go-symbols/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "unstable-2018-05-23";
   rev = "953befd75e223f514580fcb698aead0dd6ad3421";
 
-  goPackagePath = "github.com/acroca/go-symbols";
   goDeps = ./deps.nix;
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/tools/goa/default.nix b/pkgs/development/tools/goa/default.nix
index 7469d506244b..5c0ecf6c6e0f 100644
--- a/pkgs/development/tools/goa/default.nix
+++ b/pkgs/development/tools/goa/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "goa-${version}";
   version = "1.4.0";
 
-  goPackagePath = "github.com/goadesign/goa";
   subPackages = [ "goagen" ];
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/tools/gocode-gomod/default.nix b/pkgs/development/tools/gocode-gomod/default.nix
index b0069d3488e0..665cc7a833b7 100644
--- a/pkgs/development/tools/gocode-gomod/default.nix
+++ b/pkgs/development/tools/gocode-gomod/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "2018-10-16";
   rev = "12640289f65065d652cc942ffa01a52bece1dd53";
 
-  goPackagePath = "github.com/stamblerre/gocode";
 
   # we must allow references to the original `go` package,
   # because `gocode` needs to dig into $GOROOT to provide completions for the
diff --git a/pkgs/development/tools/gocode/default.nix b/pkgs/development/tools/gocode/default.nix
index 3351c0e986b3..a669cb391616 100644
--- a/pkgs/development/tools/gocode/default.nix
+++ b/pkgs/development/tools/gocode/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "2018-11-05";
   rev = "0af7a86943a6e0237c90f8aeb74a882e1862c898";
 
-  goPackagePath = "github.com/mdempsky/gocode";
   excludedPackages = ''internal/suggest/testdata'';
 
   # we must allow references to the original `go` package,
diff --git a/pkgs/development/tools/goconst/default.nix b/pkgs/development/tools/goconst/default.nix
index 9ef94ffdc7fa..c3e7b3fcdb0a 100644
--- a/pkgs/development/tools/goconst/default.nix
+++ b/pkgs/development/tools/goconst/default.nix
@@ -7,7 +7,6 @@ buildGoPackage rec {
   name = "goconst-${version}";
   version = "1.1.0";
 
-  goPackagePath = "github.com/jgautheron/goconst";
   excludedPackages = ''testdata'';
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/tools/goconvey/default.nix b/pkgs/development/tools/goconvey/default.nix
index fcdb56460e19..67a42d94cfbd 100644
--- a/pkgs/development/tools/goconvey/default.nix
+++ b/pkgs/development/tools/goconvey/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "goconvey-${version}";
   version = "1.6.3";
 
-  goPackagePath = "github.com/smartystreets/goconvey";
   excludedPackages = "web/server/watch/integration_testing";
 
   goDeps = ./deps.nix;
diff --git a/pkgs/development/tools/gocyclo/default.nix b/pkgs/development/tools/gocyclo/default.nix
index 91ebaff803eb..ef9a40077c56 100644
--- a/pkgs/development/tools/gocyclo/default.nix
+++ b/pkgs/development/tools/gocyclo/default.nix
@@ -8,7 +8,6 @@ buildGoPackage rec {
   version = "2015-02-08";
   rev = "aa8f8b160214d8dfccfe3e17e578dd0fcc6fede7";
 
-  goPackagePath = "github.com/alecthomas/gocyclo";
 
   src = fetchFromGitHub {
     inherit rev;
diff --git a/pkgs/development/tools/gogetdoc/default.nix b/pkgs/development/tools/gogetdoc/default.nix
index 7724ee49465c..e89a05c968bc 100644
--- a/pkgs/development/tools/gogetdoc/default.nix
+++ b/pkgs/development/tools/gogetdoc/default.nix
@@ -8,7 +8,6 @@ buildGoPackage rec {
   version = "2018-10-25";
   rev = "9098cf5fc236a5e25060730544af2ba6d65cd968";
 
-  goPackagePath = "github.com/zmb3/gogetdoc";
   excludedPackages = "\\(testdata\\)";
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/tools/golangci-lint/default.nix b/pkgs/development/tools/golangci-lint/default.nix
index d2db1f1a2a69..ea1785a57234 100644
--- a/pkgs/development/tools/golangci-lint/default.nix
+++ b/pkgs/development/tools/golangci-lint/default.nix
@@ -3,7 +3,6 @@
 buildGoPackage rec {
   name = "golangci-lint-${version}";
   version = "1.9.2";
-  goPackagePath = "github.com/golangci/golangci-lint";
 
   subPackages = [ "cmd/golangci-lint" ];
 
diff --git a/pkgs/development/tools/gometalinter/default.nix b/pkgs/development/tools/gometalinter/default.nix
index cce678e9d073..906d36f8cd95 100644
--- a/pkgs/development/tools/gometalinter/default.nix
+++ b/pkgs/development/tools/gometalinter/default.nix
@@ -42,7 +42,6 @@ in buildGoPackage rec {
   name = "gometalinter-${version}";
   version = "2.0.11";
 
-  goPackagePath = "github.com/alecthomas/gometalinter";
   excludedPackages = "\\(regressiontests\\)";
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/tools/gomodifytags/default.nix b/pkgs/development/tools/gomodifytags/default.nix
index 112e1769f212..5dd5cd4ca31c 100644
--- a/pkgs/development/tools/gomodifytags/default.nix
+++ b/pkgs/development/tools/gomodifytags/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "2018-09-14";
   rev = "141225bf62b6e5c9c0c9554a2e993e8c30aebb1d";
 
-  goPackagePath = "github.com/fatih/gomodifytags";
 
   src = fetchFromGitHub {
     inherit rev;
diff --git a/pkgs/development/tools/gopkgs/default.nix b/pkgs/development/tools/gopkgs/default.nix
index 89a1da772701..2476cce156cc 100644
--- a/pkgs/development/tools/gopkgs/default.nix
+++ b/pkgs/development/tools/gopkgs/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "gopkgs-${version}";
   version = "2.0.1";
 
-  goPackagePath = "github.com/uudashr/gopkgs";
   goDeps = ./deps.nix;
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/tools/gosec/default.nix b/pkgs/development/tools/gosec/default.nix
index 7ee87b8f8483..4d7f037b6f48 100644
--- a/pkgs/development/tools/gosec/default.nix
+++ b/pkgs/development/tools/gosec/default.nix
@@ -7,7 +7,6 @@ buildGoPackage rec {
   name = "gosec-${version}";
   version = "1.2.0";
 
-  goPackagePath = "github.com/securego/gosec";
   excludedPackages = ''cmd/tlsconfig'';
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/tools/gotests/default.nix b/pkgs/development/tools/gotests/default.nix
index 6c8270f85986..6a686929d2e7 100644
--- a/pkgs/development/tools/gotests/default.nix
+++ b/pkgs/development/tools/gotests/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "1.5.2";
   rev = "v${version}";
 
-  goPackagePath = "github.com/cweill/gotests";
   excludedPackages = "testdata";
   goDeps = ./deps.nix;
 
diff --git a/pkgs/development/tools/govendor/default.nix b/pkgs/development/tools/govendor/default.nix
index 2030c8ba444a..e2488812edc4 100644
--- a/pkgs/development/tools/govendor/default.nix
+++ b/pkgs/development/tools/govendor/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "govendor-${version}";
   version = "1.0.9";
 
-  goPackagePath = "github.com/kardianos/govendor";
 
   src = fetchFromGitHub {
     owner = "kardianos";
diff --git a/pkgs/development/tools/gox/default.nix b/pkgs/development/tools/gox/default.nix
index b28bf24892c2..fc1f59e1a9a0 100644
--- a/pkgs/development/tools/gox/default.nix
+++ b/pkgs/development/tools/gox/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "gox-${version}";
   version = "20181025";
 
-  goPackagePath = "github.com/mitchellh/gox";
 
   src = fetchFromGitHub {
     owner = "mitchellh";
diff --git a/pkgs/development/tools/gron/default.nix b/pkgs/development/tools/gron/default.nix
index ebe76197ef4e..0a5f87a3d712 100644
--- a/pkgs/development/tools/gron/default.nix
+++ b/pkgs/development/tools/gron/default.nix
@@ -6,7 +6,6 @@ buildGoPackage rec {
 
   owner = "tomnomnom";
   repo = "gron";
-  goPackagePath = "github.com/${owner}/${repo}";
 
   src = fetchFromGitHub {
     inherit owner repo;
diff --git a/pkgs/development/tools/hcloud/default.nix b/pkgs/development/tools/hcloud/default.nix
index fd05e12b4d55..d7a998beeb50 100644
--- a/pkgs/development/tools/hcloud/default.nix
+++ b/pkgs/development/tools/hcloud/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "hcloud-${version}";
   version = "1.11.0";
   
-  goPackagePath = "github.com/hetznercloud/cli";
 
   src = fetchFromGitHub {
     owner = "hetznercloud";
diff --git a/pkgs/development/tools/iferr/default.nix b/pkgs/development/tools/iferr/default.nix
index e2aebe9b2dc2..7d2b4ade8f96 100644
--- a/pkgs/development/tools/iferr/default.nix
+++ b/pkgs/development/tools/iferr/default.nix
@@ -8,7 +8,6 @@ buildGoPackage rec {
   version = "2018-06-15";
   rev = "bb332a3b1d9129b6486c7ddcb7030c11b05cfc88";
 
-  goPackagePath = "github.com/koron/iferr";
 
   src = fetchFromGitHub {
     inherit rev;
diff --git a/pkgs/development/tools/impl/default.nix b/pkgs/development/tools/impl/default.nix
index 69bbf8afe5ac..29ff6083c8ab 100644
--- a/pkgs/development/tools/impl/default.nix
+++ b/pkgs/development/tools/impl/default.nix
@@ -8,7 +8,6 @@ buildGoPackage rec {
   version = "2018-02-27";
   rev = "3d0f908298c49598b6aa84f101c69670e15d1d03";
 
-  goPackagePath = "github.com/josharian/impl";
 
   src = fetchFromGitHub {
     inherit rev;
diff --git a/pkgs/development/tools/ineffassign/default.nix b/pkgs/development/tools/ineffassign/default.nix
index 10e5c61025ab..24c6e3e46066 100644
--- a/pkgs/development/tools/ineffassign/default.nix
+++ b/pkgs/development/tools/ineffassign/default.nix
@@ -8,7 +8,6 @@ buildGoPackage rec {
   version = "2018-09-09";
 	rev = "1003c8bd00dc2869cb5ca5282e6ce33834fed514";
 
-  goPackagePath = "github.com/gordonklaus/ineffassign";
   excludedPackages = ''testdata'';
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/tools/jid/default.nix b/pkgs/development/tools/jid/default.nix
index 4833755b3ee3..991c788a0bc0 100644
--- a/pkgs/development/tools/jid/default.nix
+++ b/pkgs/development/tools/jid/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "jid-${version}";
   version = "0.7.2";
 
-  goPackagePath = "github.com/simeji/jid";
 
   src = fetchFromGitHub {
     owner = "simeji";
diff --git a/pkgs/development/tools/jmespath/default.nix b/pkgs/development/tools/jmespath/default.nix
index c53d6608efd3..20d0c01cb8e0 100644
--- a/pkgs/development/tools/jmespath/default.nix
+++ b/pkgs/development/tools/jmespath/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "0.2.2";
   rev = "${version}";
 
-  goPackagePath = "github.com/jmespath/go-jmespath";
 
   src = fetchFromGitHub {
     inherit rev;
diff --git a/pkgs/development/tools/jp/default.nix b/pkgs/development/tools/jp/default.nix
index e8e8acd6a9a4..fa02d49642de 100644
--- a/pkgs/development/tools/jp/default.nix
+++ b/pkgs/development/tools/jp/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "0.1.2";
   rev = "${version}";
 
-  goPackagePath = "github.com/jmespath/jp";
 
   src = fetchFromGitHub {
     inherit rev;
diff --git a/pkgs/development/tools/json2hcl/default.nix b/pkgs/development/tools/json2hcl/default.nix
index 694428f55a6b..a6072c8c577c 100644
--- a/pkgs/development/tools/json2hcl/default.nix
+++ b/pkgs/development/tools/json2hcl/default.nix
@@ -13,7 +13,6 @@ buildGoPackage rec {
   };
 
   owner = "kvz";
-  goPackagePath = "github.com/${owner}/${pname}";
   goDeps = ./deps.nix;
 
   meta = with lib; {
diff --git a/pkgs/development/tools/kexpand/default.nix b/pkgs/development/tools/kexpand/default.nix
index a82c21b72e9e..0ba7aeb4dd23 100644
--- a/pkgs/development/tools/kexpand/default.nix
+++ b/pkgs/development/tools/kexpand/default.nix
@@ -3,7 +3,6 @@
 buildGoPackage rec {
   name = "kexpand-unstable-2017-05-12";
 
-  goPackagePath = "github.com/kopeio/kexpand";
 
   subPackages = [ "." ];
 
diff --git a/pkgs/development/tools/kube-prompt/default.nix b/pkgs/development/tools/kube-prompt/default.nix
index 60f53c74bb24..6f279b6148f4 100644
--- a/pkgs/development/tools/kube-prompt/default.nix
+++ b/pkgs/development/tools/kube-prompt/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "1.0.5";
   rev = "v${version}";
 
-  goPackagePath = "github.com/c-bata/kube-prompt";
 
   src = fetchFromGitHub {
     inherit rev;
diff --git a/pkgs/development/tools/kubicorn/default.nix b/pkgs/development/tools/kubicorn/default.nix
index fb76aed7b9eb..1459e47041cd 100644
--- a/pkgs/development/tools/kubicorn/default.nix
+++ b/pkgs/development/tools/kubicorn/default.nix
@@ -15,7 +15,6 @@ buildGoPackage rec {
   };
 
   subPackages = ["."];
-  goPackagePath = "github.com/kubicorn/kubicorn";
 
   meta = {
     description = "Simple, cloud native infrastructure for Kubernetes";
diff --git a/pkgs/development/tools/lazygit/default.nix b/pkgs/development/tools/lazygit/default.nix
index 231a2009491f..141df5ed70aa 100644
--- a/pkgs/development/tools/lazygit/default.nix
+++ b/pkgs/development/tools/lazygit/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "lazygit-${version}";
   version = "0.5";
 
-  goPackagePath = "github.com/jesseduffield/lazygit";
 
   src = fetchFromGitHub {
     owner = "jesseduffield";
diff --git a/pkgs/development/tools/leaps/default.nix b/pkgs/development/tools/leaps/default.nix
index afac17b52519..d6d7b2e9cd7d 100644
--- a/pkgs/development/tools/leaps/default.nix
+++ b/pkgs/development/tools/leaps/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "leaps-${version}";
   version = "0.9.0";
 
-  goPackagePath = "github.com/Jeffail/leaps";
 
   src = fetchFromGitHub {
     owner = "Jeffail";
diff --git a/pkgs/development/tools/librarian-puppet-go/default.nix b/pkgs/development/tools/librarian-puppet-go/default.nix
index 58f50dd2f7e3..c6bad63e1a3d 100644
--- a/pkgs/development/tools/librarian-puppet-go/default.nix
+++ b/pkgs/development/tools/librarian-puppet-go/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "librarian-puppet-go-${version}";
   version = "0.3.9";
 
-  goPackagePath = "github.com/tmtk75/librarian-puppet-go";
 
   src = fetchFromGitHub {
     owner = "tmtk75";
diff --git a/pkgs/development/tools/maligned/default.nix b/pkgs/development/tools/maligned/default.nix
index 7e5cbaddd8b3..41a48ac1af92 100644
--- a/pkgs/development/tools/maligned/default.nix
+++ b/pkgs/development/tools/maligned/default.nix
@@ -8,7 +8,6 @@ buildGoPackage rec {
   version = "2018-07-07";
   rev = "6e39bd26a8c8b58c5a22129593044655a9e25959";
 
-  goPackagePath = "github.com/mdempsky/maligned";
 
   src = fetchFromGitHub {
     inherit rev;
diff --git a/pkgs/development/tools/manul/default.nix b/pkgs/development/tools/manul/default.nix
index a5dd0a882728..9bb90a088290 100644
--- a/pkgs/development/tools/manul/default.nix
+++ b/pkgs/development/tools/manul/default.nix
@@ -3,7 +3,6 @@
 buildGoPackage rec {
   name = "manul-unstable-2016-09-30";
 
-  goPackagePath = "github.com/kovetskiy/manul";
   excludedPackages = "tests";
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/tools/misc/elfinfo/default.nix b/pkgs/development/tools/misc/elfinfo/default.nix
index 51a5f52d3759..1a9f230f1874 100644
--- a/pkgs/development/tools/misc/elfinfo/default.nix
+++ b/pkgs/development/tools/misc/elfinfo/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "elfinfo-${version}";
   version = "0.7.5";
 
-  goPackagePath = "github.com/xyproto/elfinfo";
   src = fetchFromGitHub {
     rev = version;
     owner = "xyproto";
diff --git a/pkgs/development/tools/misc/hound/default.nix b/pkgs/development/tools/misc/hound/default.nix
index f1875ee0903a..51b3a259b57a 100644
--- a/pkgs/development/tools/misc/hound/default.nix
+++ b/pkgs/development/tools/misc/hound/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "2018-11-02";
   rev = "74ec7448a234d8d09e800b92e52c92e378c07742";
 
-  goPackagePath = "github.com/etsy/hound";
 
   src = fetchFromGitHub {
     inherit rev;
diff --git a/pkgs/development/tools/misc/linuxkit/default.nix b/pkgs/development/tools/misc/linuxkit/default.nix
index 27f49ebcf38c..b1bab4e252c1 100644
--- a/pkgs/development/tools/misc/linuxkit/default.nix
+++ b/pkgs/development/tools/misc/linuxkit/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "2017-07-08";
   rev = "8ca19a84d5281b1b15c7a48c21e5786943b47f1c";
 
-  goPackagePath = "github.com/linuxkit/linuxkit";
 
   src = fetchFromGitHub {
     owner = "linuxkit";
diff --git a/pkgs/development/tools/misc/md2man/default.nix b/pkgs/development/tools/misc/md2man/default.nix
index 23b7119e7d74..c7ebee9ce79c 100644
--- a/pkgs/development/tools/misc/md2man/default.nix
+++ b/pkgs/development/tools/misc/md2man/default.nix
@@ -6,7 +6,6 @@ buildGoPackage rec {
   name = "go-md2man-${version}";
   version = "1.0.6";
 
-  goPackagePath = "github.com/cpuguy83/go-md2man";
 
   src = fetchFromGitHub {
     rev = "v${version}";
diff --git a/pkgs/development/tools/misc/moby/default.nix b/pkgs/development/tools/misc/moby/default.nix
index c45e7841d450..8d02ff36294a 100644
--- a/pkgs/development/tools/misc/moby/default.nix
+++ b/pkgs/development/tools/misc/moby/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "2017-07-06";
   rev = "d87a3f9990ed24ebbb51695879cd640cb07a4b40";
 
-  goPackagePath = "github.com/moby/tool";
 
   src = fetchFromGitHub {
     owner = "moby";
diff --git a/pkgs/development/tools/mustache-go/default.nix b/pkgs/development/tools/mustache-go/default.nix
index 0b060624de3d..b835e4f2cf1a 100644
--- a/pkgs/development/tools/mustache-go/default.nix
+++ b/pkgs/development/tools/mustache-go/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "mustache-go-${version}";
   version = "1.0.1";
 
-  goPackagePath = "github.com/cbroglie/mustache";
 
   src = fetchFromGitHub {
     owner = "cbroglie";
diff --git a/pkgs/development/tools/packer/default.nix b/pkgs/development/tools/packer/default.nix
index 25ec443be42b..6e75c45dc592 100644
--- a/pkgs/development/tools/packer/default.nix
+++ b/pkgs/development/tools/packer/default.nix
@@ -3,7 +3,6 @@ buildGoPackage rec {
   name = "packer-${version}";
   version = "1.3.1";
 
-  goPackagePath = "github.com/hashicorp/packer";
 
   subPackages = [ "." ];
 
diff --git a/pkgs/development/tools/pet/default.nix b/pkgs/development/tools/pet/default.nix
index da510e5251bf..2bce0103392d 100644
--- a/pkgs/development/tools/pet/default.nix
+++ b/pkgs/development/tools/pet/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "pet-${version}";
   version = "0.3.2";
 
-  goPackagePath = "github.com/knqyf263/pet";
 
   src = fetchFromGitHub {
     owner = "knqyf263";
diff --git a/pkgs/development/tools/quicktemplate/default.nix b/pkgs/development/tools/quicktemplate/default.nix
index e283c162092a..2b52287fc0dd 100644
--- a/pkgs/development/tools/quicktemplate/default.nix
+++ b/pkgs/development/tools/quicktemplate/default.nix
@@ -3,7 +3,6 @@
 buildGoPackage rec {
   name = "quicktemplate-unstable-${version}";
   version = "2018-11-26";
-  goPackagePath = "github.com/valyala/quicktemplate";
   goDeps = ./deps.nix;
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/tools/reflex/default.nix b/pkgs/development/tools/reflex/default.nix
index 3e69b4ffa073..91303a491bab 100644
--- a/pkgs/development/tools/reflex/default.nix
+++ b/pkgs/development/tools/reflex/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   name = "reflex-${version}";
   version = "0.2.0";
 
-  goPackagePath = "github.com/cespare/reflex";
 
   src = fetchFromGitHub {
     owner = "cespare";
diff --git a/pkgs/development/tools/reftools/default.nix b/pkgs/development/tools/reftools/default.nix
index 6ef724022e8c..0446c082473b 100644
--- a/pkgs/development/tools/reftools/default.nix
+++ b/pkgs/development/tools/reftools/default.nix
@@ -8,7 +8,6 @@ buildGoPackage rec {
   version = "2018-09-14";
   rev = "654d0ba4f96d62286ca33cd46f7674b84f76d399";
 
-  goPackagePath = "github.com/davidrjenni/reftools";
   excludedPackages = "\\(cmd/fillswitch/test-fixtures\\)";
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/tools/richgo/default.nix b/pkgs/development/tools/richgo/default.nix
index aa537df15084..8362871553ad 100644
--- a/pkgs/development/tools/richgo/default.nix
+++ b/pkgs/development/tools/richgo/default.nix
@@ -3,7 +3,6 @@
 buildGoPackage rec {
   name = "richgo-${version}";
   version = "0.2.8";
-  goPackagePath = "github.com/kyoh86/richgo";
 
   src = fetchFromGitHub {
     owner = "kyoh86";
diff --git a/pkgs/development/tools/textql/default.nix b/pkgs/development/tools/textql/default.nix
index a3499258a999..c456f13f7e95 100644
--- a/pkgs/development/tools/textql/default.nix
+++ b/pkgs/development/tools/textql/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "textql-${version}";
   version = "2.0.3";
 
-  goPackagePath = "github.com/dinedal/textql";
 
   src = fetchFromGitHub {
     owner  = "dinedal";
diff --git a/pkgs/development/tools/toxiproxy/default.nix b/pkgs/development/tools/toxiproxy/default.nix
index 565ec7904f18..acf7f066cae1 100644
--- a/pkgs/development/tools/toxiproxy/default.nix
+++ b/pkgs/development/tools/toxiproxy/default.nix
@@ -10,7 +10,6 @@ buildGoPackage rec {
     sha256 = "1a7yry846iwi9cs9xam2vjbw73fjy45agjrwk214k0n1ziaawz2f";
   };
 
-  goPackagePath = "github.com/Shopify/toxiproxy";
   subPackages = ["cmd" "cli"];
   buildFlagsArray = "-ldflags=-X github.com/Shopify/toxiproxy.Version=v${version}";
 
diff --git a/pkgs/development/tools/tychus/default.nix b/pkgs/development/tools/tychus/default.nix
index 775e26eb6a8c..098d2bb31eda 100644
--- a/pkgs/development/tools/tychus/default.nix
+++ b/pkgs/development/tools/tychus/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "tychus-${version}";
   version = "0.6.3";
 
-  goPackagePath = "github.com/devlocker/tychus";
   goDeps = ./deps.nix;
   subPackages = [];
 
diff --git a/pkgs/development/tools/unconvert/default.nix b/pkgs/development/tools/unconvert/default.nix
index 1e81c5b9f86e..6056c72c7063 100644
--- a/pkgs/development/tools/unconvert/default.nix
+++ b/pkgs/development/tools/unconvert/default.nix
@@ -9,7 +9,6 @@ buildGoPackage rec {
   version = "2018-07-03";
   rev = "1a9a0a0a3594e9363e49545fb6a4e24ac4c68b7b";
 
-  goPackagePath = "github.com/mdempsky/unconvert";
 
   src = fetchFromGitHub {
     inherit rev;
diff --git a/pkgs/development/tools/vndr/default.nix b/pkgs/development/tools/vndr/default.nix
index 42cf6f07f4d0..dad4481b1714 100644
--- a/pkgs/development/tools/vndr/default.nix
+++ b/pkgs/development/tools/vndr/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "2018-06-23";
   rev = "81cb8916aad3c8d06193f008dba3e16f82851f52";
 
-  goPackagePath = "github.com/LK4D4/vndr";
   excludedPackages = "test";
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/tools/vultr/default.nix b/pkgs/development/tools/vultr/default.nix
index 8e17c531547d..a05d8b7e655a 100644
--- a/pkgs/development/tools/vultr/default.nix
+++ b/pkgs/development/tools/vultr/default.nix
@@ -3,7 +3,6 @@
 buildGoPackage rec {
   name = "vultr-${version}";
   version = "1.15.0";
-  goPackagePath = "github.com/JamesClonk/vultr";
 
   src = fetchFromGitHub {
     owner = "JamesClonk";
diff --git a/pkgs/development/tools/yaml2json/default.nix b/pkgs/development/tools/yaml2json/default.nix
index 1a8d7f13aff5..9c9be0f27e15 100644
--- a/pkgs/development/tools/yaml2json/default.nix
+++ b/pkgs/development/tools/yaml2json/default.nix
@@ -4,7 +4,6 @@
 buildGoPackage rec {
   name = "yaml2json-${version}";
   version = "unstable-2017-05-03";
-  goPackagePath = "github.com/bronze1man/yaml2json";
 
   goDeps = ./deps.nix;
 
diff --git a/pkgs/development/web/minify/default.nix b/pkgs/development/web/minify/default.nix
index e63f609fc2b6..4c1204c99149 100644
--- a/pkgs/development/web/minify/default.nix
+++ b/pkgs/development/web/minify/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "v2.0.0";
   rev = "41f3effd65817bac8acea89d49b3982211803a4d";
 
-  goPackagePath = "github.com/tdewolff/minify";
 
   src = fetchFromGitHub {
     inherit rev;
diff --git a/pkgs/misc/logging/beats/5.x.nix b/pkgs/misc/logging/beats/5.x.nix
index e92613025ff9..60b3e45a552f 100644
--- a/pkgs/misc/logging/beats/5.x.nix
+++ b/pkgs/misc/logging/beats/5.x.nix
@@ -11,7 +11,6 @@ let beat = package : extraArgs : buildGoPackage (rec {
         sha256 = "00g90i58c6gnyzszsx7y75vn1350hrkzrsb50xx700jqg9ii8yin";
       };
 
-      goPackagePath = "github.com/elastic/beats";
 
       subPackages = [ package ];
 
diff --git a/pkgs/misc/logging/beats/6.x.nix b/pkgs/misc/logging/beats/6.x.nix
index ce8bf44bfc05..1b5895a63d2b 100644
--- a/pkgs/misc/logging/beats/6.x.nix
+++ b/pkgs/misc/logging/beats/6.x.nix
@@ -11,7 +11,6 @@ let beat = package : extraArgs : buildGoPackage (rec {
         sha256 = "1qnrq9bhk7csgcxycb8c7975lq0p7cxw29i6sji777zv4hn7442m";
       };
 
-      goPackagePath = "github.com/elastic/beats";
 
       subPackages = [ package ];
 
diff --git a/pkgs/os-specific/linux/fscrypt/default.nix b/pkgs/os-specific/linux/fscrypt/default.nix
index da787d84d79d..0621f1641be7 100644
--- a/pkgs/os-specific/linux/fscrypt/default.nix
+++ b/pkgs/os-specific/linux/fscrypt/default.nix
@@ -6,7 +6,6 @@ buildGoPackage rec {
   name = "fscrypt-${version}";
   version = "0.2.4";
 
-  goPackagePath = "github.com/google/fscrypt";
 
   src = fetchFromGitHub {
     owner = "google";
diff --git a/pkgs/servers/caddy/default.nix b/pkgs/servers/caddy/default.nix
index a8db20cede79..b250d36859b9 100644
--- a/pkgs/servers/caddy/default.nix
+++ b/pkgs/servers/caddy/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "caddy-${version}";
   version = "0.11.1";
 
-  goPackagePath = "github.com/mholt/caddy";
 
   subPackages = [ "caddy" ];
 
diff --git a/pkgs/servers/cayley/default.nix b/pkgs/servers/cayley/default.nix
index befa36edd9e2..22934441e4ce 100644
--- a/pkgs/servers/cayley/default.nix
+++ b/pkgs/servers/cayley/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "cayley-${version}";
   version = "0.6.1";
 
-  goPackagePath = "github.com/cayleygraph/cayley";
 
   src = fetchFromGitHub {
     owner = "cayleygraph";
diff --git a/pkgs/servers/consul/default.nix b/pkgs/servers/consul/default.nix
index d1dcd78667f0..f023df09f1b6 100644
--- a/pkgs/servers/consul/default.nix
+++ b/pkgs/servers/consul/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "1.3.0";
   rev = "v${version}";
 
-  goPackagePath = "github.com/hashicorp/consul";
 
   # Note: Currently only release tags are supported, because they have the Consul UI
   # vendored. See
diff --git a/pkgs/servers/dgraph/default.nix b/pkgs/servers/dgraph/default.nix
index 5056df06e598..f6e059ab55d2 100644
--- a/pkgs/servers/dgraph/default.nix
+++ b/pkgs/servers/dgraph/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "dgraph-${version}";
   version = "0.8.2";
 
-  goPackagePath = "github.com/dgraph-io/dgraph";
 
   src = fetchFromGitHub {
     owner = "dgraph-io";
diff --git a/pkgs/servers/dns/coredns/default.nix b/pkgs/servers/dns/coredns/default.nix
index bc01d9946c71..d75098b24de0 100644
--- a/pkgs/servers/dns/coredns/default.nix
+++ b/pkgs/servers/dns/coredns/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "coredns-${version}";
   version = "005";
 
-  goPackagePath = "github.com/miekg/coredns";
   subPackages = [ "." ];
 
   src = fetchFromGitHub {
diff --git a/pkgs/servers/echoip/default.nix b/pkgs/servers/echoip/default.nix
index e71abb8bc00f..3fc88f047844 100644
--- a/pkgs/servers/echoip/default.nix
+++ b/pkgs/servers/echoip/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "echoip-${version}";
   version = "unstable-2018-11-20";
 
-  goPackagePath = "github.com/mpolden/echoip";
 
   src = fetchFromGitHub {
     owner = "mpolden";
diff --git a/pkgs/servers/etcd/default.nix b/pkgs/servers/etcd/default.nix
index d6b71f816083..d15c58869942 100644
--- a/pkgs/servers/etcd/default.nix
+++ b/pkgs/servers/etcd/default.nix
@@ -7,7 +7,6 @@ buildGoPackage rec {
   version = "3.3.1"; # After updating check that nixos tests pass
   rev = "v${version}";
 
-  goPackagePath = "github.com/coreos/etcd";
 
   src = fetchFromGitHub {
     inherit rev;
diff --git a/pkgs/servers/gnatsd/default.nix b/pkgs/servers/gnatsd/default.nix
index 81ea4056e091..7bd3e87455cc 100644
--- a/pkgs/servers/gnatsd/default.nix
+++ b/pkgs/servers/gnatsd/default.nix
@@ -7,7 +7,6 @@ buildGoPackage rec {
   version = "1.2.0";
   rev = "v${version}";
 
-  goPackagePath = "github.com/nats-io/gnatsd";
 
   src = fetchFromGitHub {
     inherit rev;
diff --git a/pkgs/servers/gotty/default.nix b/pkgs/servers/gotty/default.nix
index ebade244bdf7..ba5681d6f75f 100644
--- a/pkgs/servers/gotty/default.nix
+++ b/pkgs/servers/gotty/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "0.0.13";
   rev = "v${version}";
 
-  goPackagePath = "github.com/yudai/gotty";
 
   src = fetchFromGitHub {
     inherit rev;
diff --git a/pkgs/servers/holochain-go/default.nix b/pkgs/servers/holochain-go/default.nix
index 95ec267dba24..933de3d971ab 100644
--- a/pkgs/servers/holochain-go/default.nix
+++ b/pkgs/servers/holochain-go/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "0.1.0-alpha";
   rev = "a17510b910a7a377441c152b8dccdbae1999f63f";
 
-  goPackagePath = "github.com/holochain/holochain-proto";
 
 
   src = fetchFromGitHub {
diff --git a/pkgs/servers/http/webhook/default.nix b/pkgs/servers/http/webhook/default.nix
index 5d6b47d28b5d..a823a56e51cd 100644
--- a/pkgs/servers/http/webhook/default.nix
+++ b/pkgs/servers/http/webhook/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "webhook-${version}";
   version = "2.6.8";
 
-  goPackagePath = "github.com/adnanh/webhook";
   excludedPackages = [ "test" ];
 
   src = fetchFromGitHub {
diff --git a/pkgs/servers/hydron/default.nix b/pkgs/servers/hydron/default.nix
index c96eed7a57b3..fe4fcc24d81c 100644
--- a/pkgs/servers/hydron/default.nix
+++ b/pkgs/servers/hydron/default.nix
@@ -4,7 +4,6 @@
 buildGoPackage rec {
   name = "hydron-unstable-${version}";
   version = "2018-10-08";
-  goPackagePath = "github.com/bakape/hydron";
   goDeps = ./deps.nix;
 
   src = fetchFromGitHub {
diff --git a/pkgs/servers/interlock/default.nix b/pkgs/servers/interlock/default.nix
index f57c94cd1084..63c773cb1af8 100644
--- a/pkgs/servers/interlock/default.nix
+++ b/pkgs/servers/interlock/default.nix
@@ -7,7 +7,6 @@ buildGoPackage rec {
   version = "2016.04.13";
   rev = "v${version}";
 
-  goPackagePath = "github.com/inversepath/interlock";
 
   subPackages = [ "./cmd/interlock" ];
 
diff --git a/pkgs/servers/livepeer/default.nix b/pkgs/servers/livepeer/default.nix
index 2e17001abc50..a4ad9bb13426 100644
--- a/pkgs/servers/livepeer/default.nix
+++ b/pkgs/servers/livepeer/default.nix
@@ -6,7 +6,6 @@ buildGoPackage rec {
   name = "livepeer-${version}";
   version = "0.2.4";
 
-  goPackagePath = "github.com/livepeer/go-livepeer";
   goDeps = ./deps.nix;
 
   src = fetchFromGitHub {
diff --git a/pkgs/servers/mail/mailhog/default.nix b/pkgs/servers/mail/mailhog/default.nix
index 019c84d2898b..255a9f3cdce3 100644
--- a/pkgs/servers/mail/mailhog/default.nix
+++ b/pkgs/servers/mail/mailhog/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "1.0.0";
   rev = "v${version}";
 
-  goPackagePath = "github.com/mailhog/MailHog";
 
   src = fetchFromGitHub {
     inherit rev;
diff --git a/pkgs/servers/mattermost/matterircd.nix b/pkgs/servers/mattermost/matterircd.nix
index 6707055eaa6b..2bd486760acb 100644
--- a/pkgs/servers/mattermost/matterircd.nix
+++ b/pkgs/servers/mattermost/matterircd.nix
@@ -11,7 +11,6 @@ buildGoPackage rec {
     sha256 = "0g57g91v7208yynf758k9v73jdhz4fbc1v23p97rzrl97aq0rd5r";
   };
 
-  goPackagePath = "github.com/42wim/matterircd";
 
   meta = with stdenv.lib; {
     inherit (src.meta) homepage;
diff --git a/pkgs/servers/meguca/default.nix b/pkgs/servers/meguca/default.nix
index 504df8bae0cb..cc64ec3151fe 100644
--- a/pkgs/servers/meguca/default.nix
+++ b/pkgs/servers/meguca/default.nix
@@ -4,7 +4,6 @@
 buildGoPackage rec {
   name = "meguca-unstable-${version}";
   version = "2018-12-06";
-  goPackagePath = "github.com/bakape/meguca";
   goDeps = ./server_deps.nix;
 
   src = fetchFromGitHub {
diff --git a/pkgs/servers/mesos-dns/default.nix b/pkgs/servers/mesos-dns/default.nix
index fe1f1c6760d8..f9509ebbd643 100644
--- a/pkgs/servers/mesos-dns/default.nix
+++ b/pkgs/servers/mesos-dns/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "0.1.2";
   rev = "v${version}";
   
-  goPackagePath = "github.com/mesosphere/mesos-dns";
 
   # Avoid including the benchmarking test helper in the output:
   subPackages = [ "." ];
diff --git a/pkgs/servers/minio/default.nix b/pkgs/servers/minio/default.nix
index 2afcea8a73ea..3da1211a13de 100644
--- a/pkgs/servers/minio/default.nix
+++ b/pkgs/servers/minio/default.nix
@@ -12,7 +12,6 @@ buildGoPackage rec {
     sha256 = "076m4w6z2adl8pi9x7in8s2pa51vj4qlk3m32ibh6yhqfzpbfgd2";
   };
 
-  goPackagePath = "github.com/minio/minio";
 
   buildFlagsArray = [''-ldflags=
     -X github.com/minio/minio/cmd.Version=${version}
diff --git a/pkgs/servers/mirrorbits/default.nix b/pkgs/servers/mirrorbits/default.nix
index 10c8811c548f..3e795b62543a 100644
--- a/pkgs/servers/mirrorbits/default.nix
+++ b/pkgs/servers/mirrorbits/default.nix
@@ -24,7 +24,6 @@ buildGoPackage rec {
     rm -rf testing
   '';
 
-  goPackagePath = "github.com/etix/mirrorbits";
   goDeps = ./deps.nix;
 
   nativeBuildInputs = [ pkgconfig ];
diff --git a/pkgs/servers/monitoring/consul-alerts/default.nix b/pkgs/servers/monitoring/consul-alerts/default.nix
index a888549bb6aa..56c4fcde6256 100644
--- a/pkgs/servers/monitoring/consul-alerts/default.nix
+++ b/pkgs/servers/monitoring/consul-alerts/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "0.5.0";
   rev = "v${version}";
 
-  goPackagePath = "github.com/AcalephStorage/consul-alerts";
 
   goDeps = ./deps.nix;
 
diff --git a/pkgs/servers/monitoring/grafana-reporter/default.nix b/pkgs/servers/monitoring/grafana-reporter/default.nix
index 03ed37b8b3f5..6737d916a00c 100644
--- a/pkgs/servers/monitoring/grafana-reporter/default.nix
+++ b/pkgs/servers/monitoring/grafana-reporter/default.nix
@@ -7,7 +7,6 @@ buildGoPackage rec {
   version = "2.0.1";
   rev = "v${version}";
 
-  goPackagePath = "github.com/IzakMarais/reporter";
 
   nativeBuildInputs = [ makeWrapper ];
 
diff --git a/pkgs/servers/monitoring/kapacitor/default.nix b/pkgs/servers/monitoring/kapacitor/default.nix
index 969a58aff85d..158d6d18ae95 100644
--- a/pkgs/servers/monitoring/kapacitor/default.nix
+++ b/pkgs/servers/monitoring/kapacitor/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "kapacitor-${version}";
   version = "1.5.1";
 
-  goPackagePath = "github.com/influxdata/kapacitor";
 
   src = fetchFromGitHub {
     owner = "influxdata";
diff --git a/pkgs/servers/monitoring/mtail/default.nix b/pkgs/servers/monitoring/mtail/default.nix
index 5044aef2bb53..b12510d015cf 100644
--- a/pkgs/servers/monitoring/mtail/default.nix
+++ b/pkgs/servers/monitoring/mtail/default.nix
@@ -3,7 +3,6 @@
 buildGoPackage rec {
   name = "mtail-${version}";
   version = "3.0.0-rc4";
-  goPackagePath = "github.com/google/mtail";
 
   src = fetchFromGitHub {
     owner = "google";
diff --git a/pkgs/servers/monitoring/prometheus/bind-exporter.nix b/pkgs/servers/monitoring/prometheus/bind-exporter.nix
index db58c7e14e5f..a1bd99267fd9 100644
--- a/pkgs/servers/monitoring/prometheus/bind-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/bind-exporter.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "20161221-${stdenv.lib.strings.substring 0 7 rev}";
   rev = "4e1717c7cd5f31c47d0c37274464cbaabdd462ba";
 
-  goPackagePath = "github.com/digitalocean/bind_exporter";
 
   src = fetchFromGitHub {
     inherit rev;
diff --git a/pkgs/servers/monitoring/prometheus/blackbox-exporter.nix b/pkgs/servers/monitoring/prometheus/blackbox-exporter.nix
index 1f342adebaa0..b60cf77d2517 100644
--- a/pkgs/servers/monitoring/prometheus/blackbox-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/blackbox-exporter.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "0.12.0";
   rev = version;
 
-  goPackagePath = "github.com/prometheus/blackbox_exporter";
 
   src = fetchFromGitHub {
     rev = "v${version}";
diff --git a/pkgs/servers/monitoring/prometheus/consul-exporter.nix b/pkgs/servers/monitoring/prometheus/consul-exporter.nix
index 47abcb33ee79..ea9de941c1e8 100644
--- a/pkgs/servers/monitoring/prometheus/consul-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/consul-exporter.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "consul_exporter-${version}";
   version = "0.3.0";
 
-  goPackagePath = "github.com/prometheus/consul_exporter";
 
   src = fetchFromGitHub {
     owner = "prometheus";
diff --git a/pkgs/servers/monitoring/prometheus/dnsmasq-exporter.nix b/pkgs/servers/monitoring/prometheus/dnsmasq-exporter.nix
index e43488bbaaeb..70a741a34f87 100644
--- a/pkgs/servers/monitoring/prometheus/dnsmasq-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/dnsmasq-exporter.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "dnsmasq_exporter-${version}";
   version = "0.1.0";
 
-  goPackagePath = "github.com/google/dnsmasq_exporter";
 
   src = fetchFromGitHub {
     owner = "google";
diff --git a/pkgs/servers/monitoring/prometheus/dovecot-exporter.nix b/pkgs/servers/monitoring/prometheus/dovecot-exporter.nix
index 5a3fd23ec22e..8620a058ebf7 100644
--- a/pkgs/servers/monitoring/prometheus/dovecot-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/dovecot-exporter.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "dovecot_exporter-${version}";
   version = "0.1.3";
 
-  goPackagePath = "github.com/kumina/dovecot_exporter";
 
   src = fetchFromGitHub {
     owner = "kumina";
diff --git a/pkgs/servers/monitoring/prometheus/haproxy-exporter.nix b/pkgs/servers/monitoring/prometheus/haproxy-exporter.nix
index b2a0e3875891..42f7979e510a 100644
--- a/pkgs/servers/monitoring/prometheus/haproxy-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/haproxy-exporter.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "0.8.0";
   rev = "v${version}";
 
-  goPackagePath = "github.com/prometheus/haproxy_exporter";
 
   src = fetchFromGitHub {
     inherit rev;
diff --git a/pkgs/servers/monitoring/prometheus/mesos-exporter.nix b/pkgs/servers/monitoring/prometheus/mesos-exporter.nix
index ade9bb87d993..f12e3c93bff1 100644
--- a/pkgs/servers/monitoring/prometheus/mesos-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/mesos-exporter.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "0.1.0";
   rev = version;
 
-  goPackagePath = "github.com/prometheus/mesos_exporter";
 
   src = fetchFromGitHub {
     inherit rev;
diff --git a/pkgs/servers/monitoring/prometheus/mysqld-exporter.nix b/pkgs/servers/monitoring/prometheus/mysqld-exporter.nix
index 9180a5113492..a40ffcdb7308 100644
--- a/pkgs/servers/monitoring/prometheus/mysqld-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/mysqld-exporter.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "0.10.0";
   rev = "v${version}";
 
-  goPackagePath = "github.com/prometheus/mysqld_exporter";
 
   src = fetchFromGitHub {
     inherit rev;
diff --git a/pkgs/servers/monitoring/prometheus/nginx-exporter.nix b/pkgs/servers/monitoring/prometheus/nginx-exporter.nix
index 5c5042b6c7cd..b87d57422818 100644
--- a/pkgs/servers/monitoring/prometheus/nginx-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/nginx-exporter.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "nginx_exporter-${version}";
   version = "0.1.0";
 
-  goPackagePath = "github.com/discordianfish/nginx_exporter";
 
   src = fetchFromGitHub {
     rev = "v${version}";
diff --git a/pkgs/servers/monitoring/prometheus/node-exporter.nix b/pkgs/servers/monitoring/prometheus/node-exporter.nix
index 80ad4a32be75..cf349647d337 100644
--- a/pkgs/servers/monitoring/prometheus/node-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/node-exporter.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "0.17.0";
   rev = "v${version}";
 
-  goPackagePath = "github.com/prometheus/node_exporter";
 
   src = fetchFromGitHub {
     inherit rev;
diff --git a/pkgs/servers/monitoring/prometheus/openvpn-exporter.nix b/pkgs/servers/monitoring/prometheus/openvpn-exporter.nix
index eac962f75606..0d12f4ec0bad 100644
--- a/pkgs/servers/monitoring/prometheus/openvpn-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/openvpn-exporter.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "2017-05-15";
   rev = "a2a179a222144fa9a10030367045f075375a2803";
 
-  goPackagePath = "github.com/kumina/openvpn_exporter";
 
   src = fetchFromGitHub {
     owner = "kumina";
diff --git a/pkgs/servers/monitoring/prometheus/prom2json.nix b/pkgs/servers/monitoring/prometheus/prom2json.nix
index 5e4ebb581400..91644bb9a13e 100644
--- a/pkgs/servers/monitoring/prometheus/prom2json.nix
+++ b/pkgs/servers/monitoring/prometheus/prom2json.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "0.1.0";
   rev = "${version}";
 
-  goPackagePath = "github.com/prometheus/prom2json";
 
   src = fetchFromGitHub {
     inherit rev;
diff --git a/pkgs/servers/monitoring/prometheus/pushgateway.nix b/pkgs/servers/monitoring/prometheus/pushgateway.nix
index 6509f55d46ed..7b53c405907f 100644
--- a/pkgs/servers/monitoring/prometheus/pushgateway.nix
+++ b/pkgs/servers/monitoring/prometheus/pushgateway.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "0.4.0";
   rev = "v${version}";
 
-  goPackagePath = "github.com/prometheus/pushgateway";
 
   src = fetchFromGitHub {
     inherit rev;
diff --git a/pkgs/servers/monitoring/prometheus/snmp-exporter.nix b/pkgs/servers/monitoring/prometheus/snmp-exporter.nix
index be8fbd3d85cb..c6edb98b98a1 100644
--- a/pkgs/servers/monitoring/prometheus/snmp-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/snmp-exporter.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "snmp_exporter-${version}";
   version = "0.13.0";
 
-  goPackagePath = "github.com/prometheus/snmp_exporter";
 
   src = fetchFromGitHub {
     owner = "prometheus";
diff --git a/pkgs/servers/monitoring/prometheus/statsd-bridge.nix b/pkgs/servers/monitoring/prometheus/statsd-bridge.nix
index e5480e020372..6440e5f5c25d 100644
--- a/pkgs/servers/monitoring/prometheus/statsd-bridge.nix
+++ b/pkgs/servers/monitoring/prometheus/statsd-bridge.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "0.4.0";
   rev = version;
 
-  goPackagePath = "github.com/prometheus/statsd_bridge";
 
   src = fetchFromGitHub {
     rev = "v${version}";
diff --git a/pkgs/servers/monitoring/prometheus/surfboard-exporter.nix b/pkgs/servers/monitoring/prometheus/surfboard-exporter.nix
index 0c5cc6267659..c9e220e0b033 100644
--- a/pkgs/servers/monitoring/prometheus/surfboard-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/surfboard-exporter.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "surfboard_exporter-${version}";
   version = "2.0.0";
 
-  goPackagePath = "github.com/ipstatic/surfboard_exporter";
 
   src = fetchFromGitHub {
     rev = version;
diff --git a/pkgs/servers/monitoring/telegraf/default.nix b/pkgs/servers/monitoring/telegraf/default.nix
index 99380fbae9cb..69dc6460ecc7 100644
--- a/pkgs/servers/monitoring/telegraf/default.nix
+++ b/pkgs/servers/monitoring/telegraf/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "telegraf-${version}";
   version = "1.7.0";
 
-  goPackagePath = "github.com/influxdata/telegraf";
 
   excludedPackages = "test";
 
diff --git a/pkgs/servers/monitoring/uchiwa/default.nix b/pkgs/servers/monitoring/uchiwa/default.nix
index 1de1edfa8e11..dc6eddbb4249 100644
--- a/pkgs/servers/monitoring/uchiwa/default.nix
+++ b/pkgs/servers/monitoring/uchiwa/default.nix
@@ -12,7 +12,6 @@ let
 
   backend = buildGoPackage {
     name = "uchiwa-backend-${version}";
-    goPackagePath = "github.com/${owner}/${repo}";
     inherit src;
     postInstall = ''
       mkdir $out
diff --git a/pkgs/servers/nats-streaming-server/default.nix b/pkgs/servers/nats-streaming-server/default.nix
index cc73b2e1f6f2..dd0395760fbe 100644
--- a/pkgs/servers/nats-streaming-server/default.nix
+++ b/pkgs/servers/nats-streaming-server/default.nix
@@ -7,7 +7,6 @@ buildGoPackage rec {
   version = "0.11.2";
   rev = "v${version}";
 
-  goPackagePath = "github.com/nats-io/nats-streaming-server";
 
   src = fetchFromGitHub {
     inherit rev;
diff --git a/pkgs/servers/nosql/influxdb/default.nix b/pkgs/servers/nosql/influxdb/default.nix
index a47553b975e3..bad7f8a80f9b 100644
--- a/pkgs/servers/nosql/influxdb/default.nix
+++ b/pkgs/servers/nosql/influxdb/default.nix
@@ -15,7 +15,6 @@ buildGoPackage rec {
     -X main.version=${version}
   '' ];
 
-  goPackagePath = "github.com/influxdata/influxdb";
 
   excludedPackages = "test";
 
diff --git a/pkgs/servers/nsq/default.nix b/pkgs/servers/nsq/default.nix
index d48587c924e7..474539195baf 100644
--- a/pkgs/servers/nsq/default.nix
+++ b/pkgs/servers/nsq/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "0.3.5";
   rev = "v${version}";
 
-  goPackagePath = "github.com/bitly/nsq";
 
   src = fetchFromGitHub {
     inherit rev;
diff --git a/pkgs/servers/oauth2_proxy/default.nix b/pkgs/servers/oauth2_proxy/default.nix
index d9919005e39d..1cb3f9362a8d 100644
--- a/pkgs/servers/oauth2_proxy/default.nix
+++ b/pkgs/servers/oauth2_proxy/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "20180325-${stdenv.lib.strings.substring 0 7 rev}";
   rev = "a94b0a8b25e553f7333f7b84aeb89d9d18ec259b";
   
-  goPackagePath = "github.com/bitly/oauth2_proxy";
 
   src = fetchFromGitHub {
     inherit rev;
diff --git a/pkgs/servers/serf/default.nix b/pkgs/servers/serf/default.nix
index 4c5f71cb37d6..44c0f1cd27eb 100644
--- a/pkgs/servers/serf/default.nix
+++ b/pkgs/servers/serf/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "0.8.1";
   rev = "v${version}";
 
-  goPackagePath = "github.com/hashicorp/serf";
 
   src = fetchFromGitHub {
     owner = "hashicorp";
diff --git a/pkgs/servers/simplehttp2server/default.nix b/pkgs/servers/simplehttp2server/default.nix
index 083a224d1558..7e1fd82cfe84 100644
--- a/pkgs/servers/simplehttp2server/default.nix
+++ b/pkgs/servers/simplehttp2server/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "simplehttp2server-${version}";
   version = "3.1.3";
 
-  goPackagePath = "github.com/GoogleChromeLabs/simplehttp2server";
 
   src = fetchFromGitHub {
      owner = "GoogleChromeLabs";
diff --git a/pkgs/servers/skydns/default.nix b/pkgs/servers/skydns/default.nix
index 82d79785b11c..87f244dab77c 100644
--- a/pkgs/servers/skydns/default.nix
+++ b/pkgs/servers/skydns/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "2.5.3a";
   rev = "${version}";
   
-  goPackagePath = "github.com/skynetservices/skydns";
 
   src = fetchFromGitHub {
     inherit rev;
diff --git a/pkgs/servers/traefik/default.nix b/pkgs/servers/traefik/default.nix
index 154b56596771..617592c501c8 100644
--- a/pkgs/servers/traefik/default.nix
+++ b/pkgs/servers/traefik/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "traefik-${version}";
   version = "1.7.4";
 
-  goPackagePath = "github.com/containous/traefik";
 
   src = fetchFromGitHub {
     owner = "containous";
diff --git a/pkgs/servers/trezord/default.nix b/pkgs/servers/trezord/default.nix
index 98079c37f1f8..1315de5b279c 100644
--- a/pkgs/servers/trezord/default.nix
+++ b/pkgs/servers/trezord/default.nix
@@ -7,7 +7,6 @@ buildGoPackage rec {
   # Fixes Cgo related build failures (see https://github.com/NixOS/nixpkgs/issues/25959 )
   hardeningDisable = [ "fortify" ];
 
-  goPackagePath = "github.com/trezor/trezord-go";
 
   src = fetchFromGitHub {
     owner  = "trezor";
diff --git a/pkgs/shells/zsh/antibody/default.nix b/pkgs/shells/zsh/antibody/default.nix
index 29e79c0e5030..65add29dcb4d 100644
--- a/pkgs/shells/zsh/antibody/default.nix
+++ b/pkgs/shells/zsh/antibody/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "antibody-${version}";
   version = "4.0.2";
 
-  goPackagePath = "github.com/getantibody/antibody";
 
   src = fetchFromGitHub {
     owner  = "getantibody";
diff --git a/pkgs/tools/X11/go-sct/default.nix b/pkgs/tools/X11/go-sct/default.nix
index c750a5ce1c66..f84fb9c1230a 100644
--- a/pkgs/tools/X11/go-sct/default.nix
+++ b/pkgs/tools/X11/go-sct/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "20180605-${stdenv.lib.strings.substring 0 7 rev}";
   rev = "eb1e851f2d5017038d2b8e3653645c36d3a279f4";
 
-  goPackagePath = "github.com/d4l3k/go-sct";
 
   src = fetchFromGitHub {
     inherit rev;
diff --git a/pkgs/tools/X11/grobi/default.nix b/pkgs/tools/X11/grobi/default.nix
index 1a7fc91311e5..dd2092ff4e28 100644
--- a/pkgs/tools/X11/grobi/default.nix
+++ b/pkgs/tools/X11/grobi/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   version = "0.5.1";
   name = "grobi-${version}";
 
-  goPackagePath = "github.com/fd0/grobi";
 
   src = fetchFromGitHub {
     rev = "5ddc167b9e4f84755a515828360abda15c54b7de";
diff --git a/pkgs/tools/admin/amazon-ecr-credential-helper/default.nix b/pkgs/tools/admin/amazon-ecr-credential-helper/default.nix
index 33b83bdb558f..a99601f147ad 100644
--- a/pkgs/tools/admin/amazon-ecr-credential-helper/default.nix
+++ b/pkgs/tools/admin/amazon-ecr-credential-helper/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "amazon-ecr-credential-helper-${version}";
   version = "0.1.0";
 
-  goPackagePath = "github.com/awslabs/amazon-ecr-credential-helper";
 
   src = fetchFromGitHub {
     owner = "awslabs";
diff --git a/pkgs/tools/admin/aws-env/default.nix b/pkgs/tools/admin/aws-env/default.nix
index 19f149b02274..3c4f95641724 100644
--- a/pkgs/tools/admin/aws-env/default.nix
+++ b/pkgs/tools/admin/aws-env/default.nix
@@ -6,7 +6,6 @@ buildGoPackage rec {
   name = "${pname}-${version}";
   rev = "v${version}";
 
-  goPackagePath = "github.com/Droplr/aws-env";
 
   src = fetchFromGitHub {
     owner = "Droplr";
diff --git a/pkgs/tools/admin/aws-rotate-key/default.nix b/pkgs/tools/admin/aws-rotate-key/default.nix
index e03e7f345351..f6e56b194092 100644
--- a/pkgs/tools/admin/aws-rotate-key/default.nix
+++ b/pkgs/tools/admin/aws-rotate-key/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "aws-rotate-key-${version}";
   version = "1.0.4";
 
-  goPackagePath = "github.com/Fullscreen/aws-rotate-key";
 
   src = fetchFromGitHub {
     rev = "v${version}";
diff --git a/pkgs/tools/admin/aws-vault/default.nix b/pkgs/tools/admin/aws-vault/default.nix
index 71360f8030c5..367e66a88bdc 100644
--- a/pkgs/tools/admin/aws-vault/default.nix
+++ b/pkgs/tools/admin/aws-vault/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   pname = "aws-vault";
   version = "4.3.0";
 
-  goPackagePath = "github.com/99designs/${pname}";
 
   src = fetchFromGitHub {
     owner = "99designs";
diff --git a/pkgs/tools/admin/clair/default.nix b/pkgs/tools/admin/clair/default.nix
index 8f521ed36d09..5a74ac684ef0 100644
--- a/pkgs/tools/admin/clair/default.nix
+++ b/pkgs/tools/admin/clair/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   pname = "clair";
   version = "2.0.7";
 
-  goPackagePath = "github.com/coreos/clair";
 
   src = fetchFromGitHub {
     owner = "coreos";
diff --git a/pkgs/tools/admin/docker-credential-gcr/default.nix b/pkgs/tools/admin/docker-credential-gcr/default.nix
index 71bef3805441..98df853c3dbd 100644
--- a/pkgs/tools/admin/docker-credential-gcr/default.nix
+++ b/pkgs/tools/admin/docker-credential-gcr/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "docker-credential-gcr-${version}";
   version = "1.4.3";
 
-  goPackagePath = "github.com/GoogleCloudPlatform/docker-credential-gcr";
 
   src = fetchFromGitHub {
     owner = "GoogleCloudPlatform";
diff --git a/pkgs/tools/admin/iamy/default.nix b/pkgs/tools/admin/iamy/default.nix
index cfe336a7e830..f1d5ce3a89d3 100644
--- a/pkgs/tools/admin/iamy/default.nix
+++ b/pkgs/tools/admin/iamy/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "iamy-${version}";
   version = "2.1.1";
 
-  goPackagePath = "github.com/99designs/iamy";
 
   src = fetchFromGitHub {
     owner = "99designs";
diff --git a/pkgs/tools/admin/lego/default.nix b/pkgs/tools/admin/lego/default.nix
index 4805a94e7e9e..7f9085c61b52 100644
--- a/pkgs/tools/admin/lego/default.nix
+++ b/pkgs/tools/admin/lego/default.nix
@@ -12,7 +12,6 @@ buildGoPackage rec {
     sha256 = "1b2cv78v54afflz3gfyidkwzq7r2h5j45rmz0ybps03pr0hs4gk3";
   };
 
-  goPackagePath = "github.com/xenolf/lego";
   goDeps = ./deps.nix;
 
   meta = with lib; {
diff --git a/pkgs/tools/admin/scaleway-cli/default.nix b/pkgs/tools/admin/scaleway-cli/default.nix
index b246c7712ec9..2452df2dc19b 100644
--- a/pkgs/tools/admin/scaleway-cli/default.nix
+++ b/pkgs/tools/admin/scaleway-cli/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec{
   name = "scaleway-cli-${version}";
   version = "1.17";
 
-  goPackagePath = "github.com/scaleway/scaleway-cli";
 
   src = fetchFromGitHub {
     owner = "scaleway";
diff --git a/pkgs/tools/backup/diskrsync/default.nix b/pkgs/tools/backup/diskrsync/default.nix
index 3a5ffc30f8f2..e8ca0fab3283 100644
--- a/pkgs/tools/backup/diskrsync/default.nix
+++ b/pkgs/tools/backup/diskrsync/default.nix
@@ -13,7 +13,6 @@ buildGoPackage rec {
     sha256 = "1rpfk7ds4lpff30aq4d8rw7g9j4bl2hd1bvcwd1pfxalp222zkxn";
   };
 
-  goPackagePath = "github.com/dop251/diskrsync";
   goDeps = ./deps.nix;
 
   buildInputs = [ makeWrapper ];
diff --git a/pkgs/tools/backup/wal-g/default.nix b/pkgs/tools/backup/wal-g/default.nix
index ce9237a7c6bc..984f0e71d8cf 100644
--- a/pkgs/tools/backup/wal-g/default.nix
+++ b/pkgs/tools/backup/wal-g/default.nix
@@ -15,7 +15,6 @@ buildGoPackage rec {
 
   doCheck = true;
 
-  goPackagePath = "github.com/wal-g/wal-g";
   meta = {
     inherit (src.meta) homepage;
     license = stdenv.lib.licenses.asl20;
diff --git a/pkgs/tools/misc/blsd/default.nix b/pkgs/tools/misc/blsd/default.nix
index 8e3e08fb5e55..5acfbfbbcb49 100644
--- a/pkgs/tools/misc/blsd/default.nix
+++ b/pkgs/tools/misc/blsd/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "blsd-${version}";
   version = "2017-07-27";
 
-  goPackagePath = "github.com/junegunn/blsd";
 
   src = fetchFromGitHub {
     owner = "junegunn";
diff --git a/pkgs/tools/misc/direnv/default.nix b/pkgs/tools/misc/direnv/default.nix
index 2a02b0391aeb..9c92d074434d 100644
--- a/pkgs/tools/misc/direnv/default.nix
+++ b/pkgs/tools/misc/direnv/default.nix
@@ -3,7 +3,6 @@
 buildGoPackage rec {
   name = "direnv-${version}";
   version = "2.19.0";
-  goPackagePath = "github.com/direnv/direnv";
 
   src = fetchFromGitHub {
     owner = "direnv";
diff --git a/pkgs/tools/misc/docker-ls/default.nix b/pkgs/tools/misc/docker-ls/default.nix
index 359b450b5fe3..bf3f99014651 100644
--- a/pkgs/tools/misc/docker-ls/default.nix
+++ b/pkgs/tools/misc/docker-ls/default.nix
@@ -11,7 +11,6 @@ buildGoPackage rec {
     sha256 = "1dhadi1s3nm3r8q5a0m59fy4jdya8p7zvm22ci7ifm3mmw960xly";
   };
 
-  goPackagePath = "github.com/mayflower/docker-ls";
 
   meta = with stdenv.lib; {
     description = "Tools for browsing and manipulating docker registries";
diff --git a/pkgs/tools/misc/envsubst/default.nix b/pkgs/tools/misc/envsubst/default.nix
index 86f78af25603..ea687ed57155 100644
--- a/pkgs/tools/misc/envsubst/default.nix
+++ b/pkgs/tools/misc/envsubst/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "envsubst-${version}";
   version = "1.1.0";
 
-  goPackagePath = "github.com/a8m/envsubst";
   src = fetchFromGitHub {
     owner = "a8m";
     repo = "envsubst";
diff --git a/pkgs/tools/misc/fsql/default.nix b/pkgs/tools/misc/fsql/default.nix
index 32deb0c23067..3258c5e66a58 100644
--- a/pkgs/tools/misc/fsql/default.nix
+++ b/pkgs/tools/misc/fsql/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "fsql-${version}";
   version = "0.3.1";
 
-  goPackagePath = "github.com/kshvmdn/fsql";
 
   src = fetchFromGitHub {
     owner = "kshvmdn";
diff --git a/pkgs/tools/misc/fzf/default.nix b/pkgs/tools/misc/fzf/default.nix
index a882fe9a9ba3..0a90f83b9654 100644
--- a/pkgs/tools/misc/fzf/default.nix
+++ b/pkgs/tools/misc/fzf/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "0.17.5";
   rev = "${version}";
 
-  goPackagePath = "github.com/junegunn/fzf";
 
   src = fetchFromGitHub {
     inherit rev;
diff --git a/pkgs/tools/misc/hyperledger-fabric/default.nix b/pkgs/tools/misc/hyperledger-fabric/default.nix
index a66923b03f49..f00fe3336fa2 100644
--- a/pkgs/tools/misc/hyperledger-fabric/default.nix
+++ b/pkgs/tools/misc/hyperledger-fabric/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   pname = "hyperledger-fabric";
   version = "1.3.0";
 
-  goPackagePath = "github.com/hyperledger/fabric";
 
   # taken from https://github.com/hyperledger/fabric/blob/v1.3.0/Makefile#L108
   subPackages = [
diff --git a/pkgs/tools/misc/ical2org/default.nix b/pkgs/tools/misc/ical2org/default.nix
index 141fc968a2d4..5113fc221d90 100644
--- a/pkgs/tools/misc/ical2org/default.nix
+++ b/pkgs/tools/misc/ical2org/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "ical2org-${version}";
   version="1.1.5";
 
-  goPackagePath = "github.com/rjhorniii/ical2org";
 
   src = fetchFromGitHub {
     owner = "rjhorniii";
diff --git a/pkgs/tools/misc/kt/default.nix b/pkgs/tools/misc/kt/default.nix
index be0ceda511c4..10a6d2271874 100644
--- a/pkgs/tools/misc/kt/default.nix
+++ b/pkgs/tools/misc/kt/default.nix
@@ -11,7 +11,6 @@ buildGoPackage rec {
     sha256 = "014q39bg88vg1xdq1bz6wj982zb148sip3a42hbrinh8qj41y4yg";
   };
 
-  goPackagePath = "github.com/fgeller/kt";
 
   meta = with stdenv.lib; {
     description = "Kafka command line tool";
diff --git a/pkgs/tools/misc/massren/default.nix b/pkgs/tools/misc/massren/default.nix
index e2ff4868c9ea..176665b388ad 100644
--- a/pkgs/tools/misc/massren/default.nix
+++ b/pkgs/tools/misc/massren/default.nix
@@ -11,7 +11,6 @@ buildGoPackage rec {
     sha256 = "1bn6qy30kpxi3rkr3bplsc80xnhj0hgfl0qaczbg3zmykfmsl3bl";
   };
 
-  goPackagePath = "github.com/laurent22/massren";
 
   meta = with lib; {
     description = "Easily rename multiple files using your text editor";
diff --git a/pkgs/tools/misc/mmake/default.nix b/pkgs/tools/misc/mmake/default.nix
index 1d3a355dd950..111e78205f33 100644
--- a/pkgs/tools/misc/mmake/default.nix
+++ b/pkgs/tools/misc/mmake/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "mmake-${version}";
   version = "1.2.0";
 
-  goPackagePath = "github.com/tj/mmake";
 
   src = fetchFromGitHub {
     owner = "tj";
diff --git a/pkgs/tools/misc/mongodb-tools/default.nix b/pkgs/tools/misc/mongodb-tools/default.nix
index a728450d76e5..ff426b1906c8 100644
--- a/pkgs/tools/misc/mongodb-tools/default.nix
+++ b/pkgs/tools/misc/mongodb-tools/default.nix
@@ -14,7 +14,6 @@ buildGoPackage rec {
   version = "3.7.2";
   rev = "r${version}";
 
-  goPackagePath = "github.com/mongodb/mongo-tools";
   subPackages = map (t: t + "/main") tools;
 
   src = fetchFromGitHub {
diff --git a/pkgs/tools/misc/pgcenter/default.nix b/pkgs/tools/misc/pgcenter/default.nix
index 81a98b562f71..1666ab95db76 100644
--- a/pkgs/tools/misc/pgcenter/default.nix
+++ b/pkgs/tools/misc/pgcenter/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "pgcenter-${version}";
   version = "0.5.0";
 
-  goPackagePath = "github.com/lesovsky/pgcenter";
 
   src = fetchFromGitHub {
     owner  = "lesovsky";
diff --git a/pkgs/tools/misc/pgmetrics/default.nix b/pkgs/tools/misc/pgmetrics/default.nix
index 64d290ad89e3..7fad65246204 100644
--- a/pkgs/tools/misc/pgmetrics/default.nix
+++ b/pkgs/tools/misc/pgmetrics/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "pgmetrics-${version}";
   version = "1.5.0";
 
-  goPackagePath = "github.com/rapidloop/pgmetrics";
 
   src = fetchFromGitHub {
     owner  = "rapidloop";
diff --git a/pkgs/tools/misc/phraseapp-client/default.nix b/pkgs/tools/misc/phraseapp-client/default.nix
index 74d24db574ff..8db09c26f259 100644
--- a/pkgs/tools/misc/phraseapp-client/default.nix
+++ b/pkgs/tools/misc/phraseapp-client/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "phraseapp-client-${version}";
   version = "1.11.0";
 
-  goPackagePath = "github.com/phrase/phraseapp-client";
   subPackages = [ "." ];
 
   src = fetchFromGitHub {
diff --git a/pkgs/tools/misc/powerline-go/default.nix b/pkgs/tools/misc/powerline-go/default.nix
index b0d1afc654d8..44df6022f834 100644
--- a/pkgs/tools/misc/powerline-go/default.nix
+++ b/pkgs/tools/misc/powerline-go/default.nix
@@ -6,7 +6,6 @@ buildGoPackage rec {
   name = "${pname}-${version}";
   rev = "v${version}";
 
-  goPackagePath = "github.com/justjanne/powerline-go";
 
   src = fetchFromGitHub {
     owner = "justjanne";
diff --git a/pkgs/tools/misc/systrayhelper/default.nix b/pkgs/tools/misc/systrayhelper/default.nix
index 73e144d93aa1..efc994c92c9c 100644
--- a/pkgs/tools/misc/systrayhelper/default.nix
+++ b/pkgs/tools/misc/systrayhelper/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "0.0.4";
   rev = "ded1f2ed4d30f6ca2c89a13db0bd3046c6d6d0f9";
 
-  goPackagePath = "github.com/ssbc/systrayhelper";
 
   src = fetchFromGitHub {
     rev = "v${version}";
diff --git a/pkgs/tools/misc/teleconsole/default.nix b/pkgs/tools/misc/teleconsole/default.nix
index 2d3eb91250a8..cbc223006e9c 100644
--- a/pkgs/tools/misc/teleconsole/default.nix
+++ b/pkgs/tools/misc/teleconsole/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "teleconsole-${version}";
   version = "0.4.0";
 
-  goPackagePath = "github.com/gravitational/teleconsole";
 
   src = fetchFromGitHub {
     owner = "gravitational";
diff --git a/pkgs/tools/misc/up/default.nix b/pkgs/tools/misc/up/default.nix
index c09c5ad12f08..2dc18a8707c6 100644
--- a/pkgs/tools/misc/up/default.nix
+++ b/pkgs/tools/misc/up/default.nix
@@ -11,7 +11,6 @@ buildGoPackage rec {
     sha256 = "171bwbk2c7jbi51xdawzv7qy71492mfs9z5j0a5j52qmnr4vjjgs";
   };
 
-  goPackagePath = "github.com/akavel/up";
   goDeps = ./deps.nix;
 
   meta = with lib; {
diff --git a/pkgs/tools/misc/xmonad-log/default.nix b/pkgs/tools/misc/xmonad-log/default.nix
index c39da71e1797..5ca829277bfe 100644
--- a/pkgs/tools/misc/xmonad-log/default.nix
+++ b/pkgs/tools/misc/xmonad-log/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "xmonad-log-${version}";
   version = "0.1.0";
 
-  goPackagePath = "github.com/xintron/xmonad-log";
 
   src = fetchFromGitHub {
     owner = "xintron";
diff --git a/pkgs/tools/networking/amass/default.nix b/pkgs/tools/networking/amass/default.nix
index 16e87d2a5c97..a5146509cff1 100644
--- a/pkgs/tools/networking/amass/default.nix
+++ b/pkgs/tools/networking/amass/default.nix
@@ -8,7 +8,6 @@ buildGoPackage rec {
   name = "amass-${version}";
   version = "2.8.5";
 
-  goPackagePath = "github.com/OWASP/Amass";
 
   src = fetchFromGitHub {
     owner = "OWASP";
diff --git a/pkgs/tools/networking/assh/default.nix b/pkgs/tools/networking/assh/default.nix
index 7904ffb0d04e..4f221719c781 100644
--- a/pkgs/tools/networking/assh/default.nix
+++ b/pkgs/tools/networking/assh/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "assh-${version}";
   version = "2.7.0";
 
-  goPackagePath = "github.com/moul/advanced-ssh-config";
   subPackages = [ "cmd/assh" ];
 
   nativeBuildInputs = [ makeWrapper ];
diff --git a/pkgs/tools/networking/dd-agent/datadog-process-agent.nix b/pkgs/tools/networking/dd-agent/datadog-process-agent.nix
index 7541eee0a20e..735e41c3f64f 100644
--- a/pkgs/tools/networking/dd-agent/datadog-process-agent.nix
+++ b/pkgs/tools/networking/dd-agent/datadog-process-agent.nix
@@ -14,7 +14,6 @@ buildGoPackage rec {
   };
 
   goDeps = ./datadog-process-agent-deps.nix;
-  goPackagePath = "github.com/${owner}/${repo}";
 
   meta = with stdenv.lib; {
     description = "Live process collector for the DataDog Agent v6";
diff --git a/pkgs/tools/networking/dd-agent/datadog-trace-agent.nix b/pkgs/tools/networking/dd-agent/datadog-trace-agent.nix
index bdd3491ed18f..3545778de52a 100644
--- a/pkgs/tools/networking/dd-agent/datadog-trace-agent.nix
+++ b/pkgs/tools/networking/dd-agent/datadog-trace-agent.nix
@@ -13,7 +13,6 @@ buildGoPackage rec {
   };
 
   goDeps = ./datadog-trace-agent-deps.nix;
-  goPackagePath = "github.com/${owner}/${repo}";
 
   meta = with stdenv.lib; {
     description = "Live trace collector for the DataDog Agent v6";
diff --git a/pkgs/tools/networking/dnscrypt-proxy/2.x/default.nix b/pkgs/tools/networking/dnscrypt-proxy/2.x/default.nix
index cdf9c778838f..0bfba290392f 100644
--- a/pkgs/tools/networking/dnscrypt-proxy/2.x/default.nix
+++ b/pkgs/tools/networking/dnscrypt-proxy/2.x/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "dnscrypt-proxy2-${version}";
   version = "2.0.15";
 
-  goPackagePath = "github.com/jedisct1/dnscrypt-proxy";
 
   src = fetchFromGitHub {
     owner = "jedisct1";
diff --git a/pkgs/tools/networking/flannel/default.nix b/pkgs/tools/networking/flannel/default.nix
index e440d35e8210..56488989641d 100644
--- a/pkgs/tools/networking/flannel/default.nix
+++ b/pkgs/tools/networking/flannel/default.nix
@@ -7,7 +7,6 @@ buildGoPackage rec {
   version = "0.6.2";
   rev = "v${version}";
 
-  goPackagePath = "github.com/coreos/flannel";
 
   hardeningDisable = [ "fortify" ];
 
diff --git a/pkgs/tools/networking/goklp/default.nix b/pkgs/tools/networking/goklp/default.nix
index 88a6b74686c2..bc77893db645 100644
--- a/pkgs/tools/networking/goklp/default.nix
+++ b/pkgs/tools/networking/goklp/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "goklp-${version}";
   version = "1.6";
 
-  goPackagePath = "github.com/AppliedTrust/goklp";
 
   src = fetchFromGitHub {
     owner = "AppliedTrust";
diff --git a/pkgs/tools/networking/httplab/default.nix b/pkgs/tools/networking/httplab/default.nix
index 8ec0ce2847dd..bc5e92486e6d 100644
--- a/pkgs/tools/networking/httplab/default.nix
+++ b/pkgs/tools/networking/httplab/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "0.3.0";
   rev = "v${version}";
 
-  goPackagePath = "github.com/gchaincl/httplab";
 
   src = fetchFromGitHub {
     owner = "gchaincl";
diff --git a/pkgs/tools/networking/kail/default.nix b/pkgs/tools/networking/kail/default.nix
index e13511487170..957055cf813f 100644
--- a/pkgs/tools/networking/kail/default.nix
+++ b/pkgs/tools/networking/kail/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "kail-${version}";
   version = "0.7.0";
 
-  goPackagePath = "github.com/boz/kail";
 
   src = fetchFromGitHub {
     owner = "boz";
diff --git a/pkgs/tools/networking/minio-client/default.nix b/pkgs/tools/networking/minio-client/default.nix
index 7234d73e1144..c14d6a04b30b 100644
--- a/pkgs/tools/networking/minio-client/default.nix
+++ b/pkgs/tools/networking/minio-client/default.nix
@@ -12,7 +12,6 @@ buildGoPackage rec {
     sha256 = "1hbw3yam5lc9414f3f8yh32ycj0wz2xc934ksvjnrhkk4xzyal6h";
   };
 
-  goPackagePath = "github.com/minio/mc";
 
   buildFlagsArray = [''-ldflags=
     -X github.com/minio/mc/cmd.Version=${version}
diff --git a/pkgs/tools/networking/qr-filetransfer/default.nix b/pkgs/tools/networking/qr-filetransfer/default.nix
index 581405f63c05..b5eb97fa930a 100644
--- a/pkgs/tools/networking/qr-filetransfer/default.nix
+++ b/pkgs/tools/networking/qr-filetransfer/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "qr-filetransfer-unstable-${version}";
   version = "2018-10-22";
 
-  goPackagePath = "github.com/claudiodangelis/qr-filetransfer";
 
   src = fetchFromGitHub {
     rev = "b1e5b91aa2aa469f870c62074e879d46e353edae";
diff --git a/pkgs/tools/networking/shadowfox/default.nix b/pkgs/tools/networking/shadowfox/default.nix
index eb2fe70cf4ba..f18c39ed5670 100644
--- a/pkgs/tools/networking/shadowfox/default.nix
+++ b/pkgs/tools/networking/shadowfox/default.nix
@@ -11,7 +11,6 @@ buildGoPackage rec {
     sha256 = "07695hba72q722d18q75pwa45azg9jibj6vqnhwb7mnwz2i7hkkc";
   };
 
-  goPackagePath = "github.com/SrKomodo/shadowfox-updater";
   goDeps = ./deps.nix;
 
   buildFlags = "--tags release";
diff --git a/pkgs/tools/networking/skydive/default.nix b/pkgs/tools/networking/skydive/default.nix
index e72147937445..bbad29fe9b34 100644
--- a/pkgs/tools/networking/skydive/default.nix
+++ b/pkgs/tools/networking/skydive/default.nix
@@ -4,7 +4,6 @@
 buildGoPackage rec {
   name = "skydive-${version}";
   version = "0.17.0";
-  goPackagePath = "github.com/skydive-project/skydive";
 
   src = fetchFromGitHub {
     owner = "skydive-project";
diff --git a/pkgs/tools/networking/subfinder/default.nix b/pkgs/tools/networking/subfinder/default.nix
index 2a4cf3506df8..e664405496fc 100644
--- a/pkgs/tools/networking/subfinder/default.nix
+++ b/pkgs/tools/networking/subfinder/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "subfinder-git-${version}";
   version = "2018-07-15";
 
-  goPackagePath = "github.com/subfinder/subfinder";
 
   src = fetchFromGitHub {
     owner = "subfinder";
diff --git a/pkgs/tools/package-management/morph/default.nix b/pkgs/tools/package-management/morph/default.nix
index 27dbad884132..75f11c402487 100644
--- a/pkgs/tools/package-management/morph/default.nix
+++ b/pkgs/tools/package-management/morph/default.nix
@@ -11,7 +11,6 @@ buildGoPackage rec {
     sha256 = "0pixm48is9if9d2b4qc5mwwa4lzma6snkib6z2a1d4pmdx1lmpmm";
   };
 
-  goPackagePath = "github.com/dbcdk/morph";
   goDeps = ./deps.nix;
 
   buildInputs = [ go-bindata ];
diff --git a/pkgs/tools/package-management/nixops/nixops-dns.nix b/pkgs/tools/package-management/nixops/nixops-dns.nix
index ce31de9f65d3..91dc89264e35 100644
--- a/pkgs/tools/package-management/nixops/nixops-dns.nix
+++ b/pkgs/tools/package-management/nixops/nixops-dns.nix
@@ -7,7 +7,6 @@ buildGoPackage rec {
   version = "1.0";
 
   goDeps = ./deps.nix;
-  goPackagePath = "github.com/kamilchm/nixops-dns";
 
   src = fetchFromGitHub {
     owner = "kamilchm";
diff --git a/pkgs/tools/security/aws-okta/default.nix b/pkgs/tools/security/aws-okta/default.nix
index cdb35453d3d2..48ee38e4746c 100644
--- a/pkgs/tools/security/aws-okta/default.nix
+++ b/pkgs/tools/security/aws-okta/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "aws-okta-${version}";
   version = "0.19.0";
 
-  goPackagePath = "github.com/segmentio/aws-okta";
 
   src = fetchFromGitHub {
     owner = "segmentio";
diff --git a/pkgs/tools/security/bettercap/default.nix b/pkgs/tools/security/bettercap/default.nix
index f7e09d54de16..dceca71e9ecb 100644
--- a/pkgs/tools/security/bettercap/default.nix
+++ b/pkgs/tools/security/bettercap/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "bettercap-${version}";
   version = "2.11";
 
-  goPackagePath = "github.com/bettercap/bettercap";
 
   src = fetchFromGitHub {
     owner = "bettercap";
diff --git a/pkgs/tools/security/certmgr/default.nix b/pkgs/tools/security/certmgr/default.nix
index fa3076e8b593..8e54217f5ec8 100644
--- a/pkgs/tools/security/certmgr/default.nix
+++ b/pkgs/tools/security/certmgr/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   version = "1.6.1";
   name = "certmgr-${version}";
 
-  goPackagePath = "github.com/cloudflare/certmgr/";
 
   src = fetchFromGitHub {
     owner = "cloudflare";
diff --git a/pkgs/tools/security/certstrap/default.nix b/pkgs/tools/security/certstrap/default.nix
index e0935f0f7606..2d71d112d059 100644
--- a/pkgs/tools/security/certstrap/default.nix
+++ b/pkgs/tools/security/certstrap/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "certstrap-${version}";
   version = "1.1.1";
 
-  goPackagePath = "github.com/square/certstrap";
 
   src = fetchFromGitHub {
     owner = "square";
diff --git a/pkgs/tools/security/cfssl/default.nix b/pkgs/tools/security/cfssl/default.nix
index 750539b3ace8..d872f65401f9 100644
--- a/pkgs/tools/security/cfssl/default.nix
+++ b/pkgs/tools/security/cfssl/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "cfssl-${version}";
   version = "1.3.2";
 
-  goPackagePath = "github.com/cloudflare/cfssl";
 
   src = fetchFromGitHub {
     owner = "cloudflare";
diff --git a/pkgs/tools/security/gopass/default.nix b/pkgs/tools/security/gopass/default.nix
index 33b60ae6fe26..d6a3c6e5e6dd 100644
--- a/pkgs/tools/security/gopass/default.nix
+++ b/pkgs/tools/security/gopass/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   version = "1.8.4";
   name = "gopass-${version}";
 
-  goPackagePath = "github.com/gopasspw/gopass";
 
   nativeBuildInputs = [ makeWrapper ];
 
diff --git a/pkgs/tools/security/hologram/default.nix b/pkgs/tools/security/hologram/default.nix
index e6c375599a92..15904354a004 100644
--- a/pkgs/tools/security/hologram/default.nix
+++ b/pkgs/tools/security/hologram/default.nix
@@ -11,7 +11,6 @@ buildGoPackage rec {
     sha256 = "00scryz8js6gbw8lp2y23qikbazz2dd992r97rqh0l1q4baa0ckn";
   };
 
-  goPackagePath = "github.com/AdRoll/hologram";
 
   goDeps = ./deps.nix;
 
diff --git a/pkgs/tools/security/kbfs/default.nix b/pkgs/tools/security/kbfs/default.nix
index 7c96085d37f6..839b59884aba 100644
--- a/pkgs/tools/security/kbfs/default.nix
+++ b/pkgs/tools/security/kbfs/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "kbfs-${version}";
   version = "2.11.0";
 
-  goPackagePath = "github.com/keybase/kbfs";
   subPackages = [ "kbfsfuse" "kbfsgit/git-remote-keybase" ];
 
   dontRenameImports = true;
diff --git a/pkgs/tools/security/keybase/default.nix b/pkgs/tools/security/keybase/default.nix
index b27b4ac24c0a..3bea283c3c21 100644
--- a/pkgs/tools/security/keybase/default.nix
+++ b/pkgs/tools/security/keybase/default.nix
@@ -7,7 +7,6 @@ buildGoPackage rec {
   name = "keybase-${version}";
   version = "2.11.0";
 
-  goPackagePath = "github.com/keybase/client";
   subPackages = [ "go/keybase" ];
 
   dontRenameImports = true;
diff --git a/pkgs/tools/security/notary/default.nix b/pkgs/tools/security/notary/default.nix
index 071bfdaea005..188f2472715b 100644
--- a/pkgs/tools/security/notary/default.nix
+++ b/pkgs/tools/security/notary/default.nix
@@ -22,7 +22,6 @@ buildGoPackage rec {
     runHook postBuild
   '';
 
-  goPackagePath = "github.com/theupdateframework/notary";
 
   installPhase = ''
     runHook preInstall
diff --git a/pkgs/tools/security/saml2aws/default.nix b/pkgs/tools/security/saml2aws/default.nix
index e90517f1581b..dbd34abb9fcf 100644
--- a/pkgs/tools/security/saml2aws/default.nix
+++ b/pkgs/tools/security/saml2aws/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "saml2aws-${version}";
   version = "2.10.0";
 
-  goPackagePath = "github.com/versent/saml2aws";
   goDeps = ./deps.nix;
 
   buildFlagsArray = ''
diff --git a/pkgs/tools/system/confd/default.nix b/pkgs/tools/system/confd/default.nix
index 3dc2a5caeb91..374fb967bc95 100644
--- a/pkgs/tools/system/confd/default.nix
+++ b/pkgs/tools/system/confd/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "0.9.0";
   rev = "v${version}";
 
-  goPackagePath = "github.com/kelseyhightower/confd";
   subPackages = [ "./" ];
 
   src = fetchFromGitHub {
diff --git a/pkgs/tools/system/consul-template/default.nix b/pkgs/tools/system/consul-template/default.nix
index 35c57dd8ea91..672081f78c7c 100644
--- a/pkgs/tools/system/consul-template/default.nix
+++ b/pkgs/tools/system/consul-template/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "0.19.4";
   rev = "v${version}";
 
-  goPackagePath = "github.com/hashicorp/consul-template";
 
   src = fetchFromGitHub {
     inherit rev;
diff --git a/pkgs/tools/system/ctop/default.nix b/pkgs/tools/system/ctop/default.nix
index 533f0ab11e40..956143cb866d 100644
--- a/pkgs/tools/system/ctop/default.nix
+++ b/pkgs/tools/system/ctop/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "2017-05-28";
   rev = "b4e1fbf29073625ec803025158636bdbcf2357f4";
 
-  goPackagePath = "github.com/bcicen/ctop";
 
   src = fetchFromGitHub {
     inherit rev;
diff --git a/pkgs/tools/system/envconsul/default.nix b/pkgs/tools/system/envconsul/default.nix
index 5f013157e32b..a04b36cb7535 100644
--- a/pkgs/tools/system/envconsul/default.nix
+++ b/pkgs/tools/system/envconsul/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "0.7.3";
   rev = "v${version}";
 
-  goPackagePath = "github.com/hashicorp/envconsul";
 
   src = fetchFromGitHub {
     inherit rev;
diff --git a/pkgs/tools/system/gotop/default.nix b/pkgs/tools/system/gotop/default.nix
index 2b918d155817..9c52e370238c 100644
--- a/pkgs/tools/system/gotop/default.nix
+++ b/pkgs/tools/system/gotop/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "gotop-${version}";
   version = "1.7.1";
 
-  goPackagePath = "github.com/cjbassi/gotop";
 
   src = fetchFromGitHub {
     repo = "gotop";
diff --git a/pkgs/tools/system/journalbeat/default.nix b/pkgs/tools/system/journalbeat/default.nix
index 20951fe52406..8c332edeb1aa 100644
--- a/pkgs/tools/system/journalbeat/default.nix
+++ b/pkgs/tools/system/journalbeat/default.nix
@@ -9,7 +9,6 @@ in buildGoPackage rec {
   name = "journalbeat-${version}";
   version = "5.6.8";
 
-  goPackagePath = "github.com/mheese/journalbeat";
 
   buildInputs = [ makeWrapper pkgs.systemd ];
 
diff --git a/pkgs/tools/system/pcstat/default.nix b/pkgs/tools/system/pcstat/default.nix
index b673c0f929a6..eca9b4c763ac 100644
--- a/pkgs/tools/system/pcstat/default.nix
+++ b/pkgs/tools/system/pcstat/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "pcstat-unstable-${version}";
   version = "2017-05-28";
 
-  goPackagePath = "github.com/tobert/pcstat";
 
   src = fetchFromGitHub {
     rev    = "91a7346e5b462a61e876c0574cb1ba331a6a5ac5";
diff --git a/pkgs/tools/system/systemd-journal2gelf/default.nix b/pkgs/tools/system/systemd-journal2gelf/default.nix
index bfbe217c2696..053be5d235df 100644
--- a/pkgs/tools/system/systemd-journal2gelf/default.nix
+++ b/pkgs/tools/system/systemd-journal2gelf/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "SystemdJournal2Gelf-${version}";
   version = "20170413";
 
-  goPackagePath = "github.com/parse-nl/SystemdJournal2Gelf";
 
   src = fetchFromGitHub {
     rev = "862b1d60d2ba12cd8480304ca95041066cc8bdd0";
diff --git a/pkgs/tools/text/gucci/default.nix b/pkgs/tools/text/gucci/default.nix
index a04a2c65e7c3..95b6ee499007 100644
--- a/pkgs/tools/text/gucci/default.nix
+++ b/pkgs/tools/text/gucci/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "gucci-${version}";
   version = "0.1.0";
 
-  goPackagePath = "github.com/noqcks/gucci";
 
   src = fetchFromGitHub {
     owner = "noqcks";
diff --git a/pkgs/tools/text/peco/default.nix b/pkgs/tools/text/peco/default.nix
index b51f811644d1..a67e94ccadbe 100644
--- a/pkgs/tools/text/peco/default.nix
+++ b/pkgs/tools/text/peco/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "peco-${version}";
   version = "0.5.3";
 
-  goPackagePath = "github.com/peco/peco";
   subPackages = [ "cmd/peco" ];
 
   src = fetchFromGitHub {
diff --git a/pkgs/tools/text/platinum-searcher/default.nix b/pkgs/tools/text/platinum-searcher/default.nix
index 829d734a8f75..6073327df535 100644
--- a/pkgs/tools/text/platinum-searcher/default.nix
+++ b/pkgs/tools/text/platinum-searcher/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "2.1.5";
   rev = "v${version}";
 
-  goPackagePath = "github.com/monochromegane/the_platinum_searcher";
 
   src = fetchFromGitHub {
     inherit rev;
diff --git a/pkgs/tools/text/shfmt/default.nix b/pkgs/tools/text/shfmt/default.nix
index 2ab568ba8416..c6d20da307d5 100644
--- a/pkgs/tools/text/shfmt/default.nix
+++ b/pkgs/tools/text/shfmt/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "1.1.0";
   rev = "v${version}";
 
-  goPackagePath = "github.com/mvdan/sh";
 
   src = fetchFromGitHub {
     owner = "mvdan";
diff --git a/pkgs/tools/text/sift/default.nix b/pkgs/tools/text/sift/default.nix
index 421715f7c33c..0695827ec5df 100644
--- a/pkgs/tools/text/sift/default.nix
+++ b/pkgs/tools/text/sift/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "0.9.0";
   rev = "v${version}";
 
-  goPackagePath = "github.com/svent/sift";
 
   src = fetchFromGitHub {
     inherit rev;
diff --git a/pkgs/tools/text/vale/default.nix b/pkgs/tools/text/vale/default.nix
index ba7d1a336a02..ece98ea9b121 100644
--- a/pkgs/tools/text/vale/default.nix
+++ b/pkgs/tools/text/vale/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "vale-${version}";
   version = "1.3.0";
 
-  goPackagePath = "github.com/errata-ai/vale";
 
   src = fetchFromGitHub {
     owner  = "errata-ai";
diff --git a/pkgs/tools/typesetting/mmark/default.nix b/pkgs/tools/typesetting/mmark/default.nix
index 2b7a6f3ffb44..fbd129f1e25d 100644
--- a/pkgs/tools/typesetting/mmark/default.nix
+++ b/pkgs/tools/typesetting/mmark/default.nix
@@ -5,7 +5,6 @@ buildGoPackage rec {
   version = "1.3.6";
   rev = "v${version}";
 
-  goPackagePath = "github.com/miekg/mmark";
 
   src = fetchFromGitHub {
     inherit rev;
diff --git a/pkgs/tools/virtualization/awless/default.nix b/pkgs/tools/virtualization/awless/default.nix
index ff9a13c500b3..ea772008c647 100644
--- a/pkgs/tools/virtualization/awless/default.nix
+++ b/pkgs/tools/virtualization/awless/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "awless-${version}";
   version = "0.0.14";
 
-  goPackagePath = "github.com/wallix/awless";
 
   src = fetchFromGitHub {
     owner  = "wallix";
diff --git a/pkgs/tools/virtualization/distrobuilder/default.nix b/pkgs/tools/virtualization/distrobuilder/default.nix
index 54f1f492487d..e0049448ba65 100644
--- a/pkgs/tools/virtualization/distrobuilder/default.nix
+++ b/pkgs/tools/virtualization/distrobuilder/default.nix
@@ -11,7 +11,6 @@ buildGoPackage rec {
   version = "2018_10_04";
   rev = "d2329be9569d45028a38836186d2353b8ddfe1ca";
 
-  goPackagePath = "github.com/lxc/distrobuilder";
 
   src = fetchFromGitHub {
     inherit rev;
diff --git a/pkgs/tools/virtualization/govc/default.nix b/pkgs/tools/virtualization/govc/default.nix
index 527c47ffc34c..322efba62362 100644
--- a/pkgs/tools/virtualization/govc/default.nix
+++ b/pkgs/tools/virtualization/govc/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "govc-${version}";
   version = "0.16.0";
 
-  goPackagePath = "github.com/vmware/govmomi";
 
   subPackages = [ "govc" ];
 
diff --git a/pkgs/tools/virtualization/marathonctl/default.nix b/pkgs/tools/virtualization/marathonctl/default.nix
index 66618e59122a..c8a2e74dd0f9 100644
--- a/pkgs/tools/virtualization/marathonctl/default.nix
+++ b/pkgs/tools/virtualization/marathonctl/default.nix
@@ -4,7 +4,6 @@ buildGoPackage rec {
   name = "marathonctl-unstable-${version}";
   version = "2017-03-06";
 
-  goPackagePath = "github.com/shoenig/marathonctl";
   subPackages = [ "." ];
   goDeps = ./deps.nix;
 
