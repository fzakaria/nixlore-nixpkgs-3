From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd's PermissionsStartOnly is deprecated
Date: Sun, 08 Mar 2026 17:21:28 +0000
Message-ID: <53852.c4019592378@nixpkgs.nixlore.dev>
In-Reply-To: <53852@nixpkgs.nixlore.dev>
References: <53852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53852#issuecomment-4019592378
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

List of remaining instances of PermissionsStartOnly:

* [ ] `nixos/modules/services/backup/tarsnap.nix`
* [ ] `nixos/modules/services/cluster/hadoop/yarn.nix`
* [ ] `nixos/modules/services/cluster/kubernetes/pki.nix`
* [ ] `nixos/modules/services/continuous-integration/hydra/default.nix`
* [ ] `nixos/modules/services/databases/aerospike.nix`
* [ ] `nixos/modules/services/databases/foundationdb.nix`
* [ ] `nixos/modules/services/databases/mongodb.nix`
* [ ] `nixos/modules/services/databases/neo4j.nix`
* [ ] `nixos/modules/services/databases/opentsdb.nix`
* [ ] `nixos/modules/services/databases/rethinkdb.nix`
* [ ] `nixos/modules/services/editors/infinoted.nix`
* [ ] `nixos/modules/services/hardware/lirc.nix`
* [ ] `nixos/modules/services/home-automation/homebridge.nix`
* [ ] `nixos/modules/services/mail/dkimproxy-out.nix`
* [ ] `nixos/modules/services/misc/errbot.nix`
  * #497959 
* [ ] `nixos/modules/services/misc/gammu-smsd.nix`
* [ ] `nixos/modules/services/misc/taskserver/default.nix`
* [ ] `nixos/modules/services/monitoring/bosun.nix`
* [ ] `nixos/modules/services/monitoring/datadog-agent.nix`
* [ ] `nixos/modules/services/monitoring/graphite.nix`
* [ ] `nixos/modules/services/networking/consul.nix`
* [ ] `nixos/modules/services/networking/sslh.nix`
* [ ] `nixos/modules/services/networking/xrdp.nix`
* [ ] `nixos/modules/services/search/elasticsearch.nix`
* [ ] `nixos/modules/services/web-apps/matomo.nix`
* [ ] `nixos/modules/services/web-servers/tomcat.nix`
* [ ] `nixos/modules/services/web-servers/varnish/default.nix`
