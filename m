From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nobody/nogroup shouldn't be used
Date: Fri, 10 Apr 2026 10:26:51 +0000
Message-ID: <55370.c4222850034@nixpkgs.nixlore.dev>
In-Reply-To: <55370@nixpkgs.nixlore.dev>
References: <55370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55370#issuecomment-4222850034
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated list as of 2026-04-10

### legitimate use, but could use a dedicated user

- [ ] nixos/modules/tasks/filesystems/nfs.nix
- [ ] nixos/modules/services/network-filesystems/diod.nix
- [ ] nixos/modules/services/network-filesystems/rsyncd.nix

### provides nobody/nogroup (eventually should be removed by default)

- [ ] nixos/modules/config/users-groups.nix
- [ ] nixos/modules/misc/ids.nix
- [ ] pkgs/by-name/fa/fakeNss/package.nix
- [ ] nixos/tests/gitlab/runner/podman-runner/nix-image.nix

### bad examples using nobody/nogroup

- [x] nixos/modules/hardware/cpu/x86-msr.nix
- [x] nixos/modules/services/web-servers/mighttpd2.nix
- [x] nixos/modules/virtualisation/oci-containers.nix
- [x] pkgs/build-support/docker/examples.nix
- [x] nixos/modules/services/networking/nftables.nix
- [x] nixos/modules/services/networking/ocserv.nix

### nobody/nogroup used for one-shot command

- [x] nixos/tests/wpa_supplicant.nix
- [x] pkgs/build-support/fetchfossil/builder.sh
- [x] pkgs/build-support/fetchfossil/nix-prefetch-fossil
- [ ] pkgs/os-specific/linux/iptables/default.nix
- [x] pkgs/by-name/ro/rofi-unwrapped/package.nix
- [x] pkgs/by-name/po/povray/package.nix
- [x] pkgs/by-name/ne/nexusmods-app/package.nix (deprecated)

### nobody/nogroup used for daemons/file ownership

- [ ] nixos/modules/programs/cpu-energy-meter.nix
- [ ] nixos/modules/programs/pqos-wrapper.nix
- [ ] nixos/modules/services/backup/mysql-backup.nix
- [ ] nixos/modules/services/finance/taler/common.nix
- [ ] nixos/modules/services/hardware/triggerhappy.nix
- [ ] nixos/modules/services/logging/heartbeat.nix
- [ ] nixos/modules/services/mail/mailhog.nix
- [ ] nixos/modules/services/mail/postfix.nix
- [ ] nixos/modules/services/misc/cpuminer-cryptonight.nix
- [ ] nixos/modules/services/misc/sssd.nix
- [ ] nixos/modules/services/misc/tautulli.nix
- [ ] pkgs/applications/networking/sync/rsync/default.nix
- [ ] nixos/modules/services/network-filesystems/u9fs.nix
- [ ] nixos/modules/services/network-filesystems/yandex-disk.nix
- [ ] nixos/modules/services/networking/atftpd.nix
- [ ] nixos/modules/services/networking/cjdns.nix
- [ ] nixos/modules/services/networking/htpdate.nix
- [ ] nixos/modules/services/networking/hylafax/default.nix
- [ ] nixos/modules/services/networking/oidentd.nix
- [ ] nixos/modules/services/networking/quicktun.nix
- [ ] nixos/modules/services/networking/rpcbind.nix
- [ ] nixos/modules/services/networking/shadowsocks.nix
- [ ] nixos/tests/shadowsocks/common.nix
- [ ] nixos/modules/services/networking/smokeping.nix
- [ ] nixos/modules/services/networking/ssh/sshd.nix
- [ ] nixos/modules/services/networking/stunnel.nix
- [ ] nixos/modules/services/networking/unbound.nix
- [ ] nixos/modules/services/networking/xinetd.nix
- [ ] nixos/modules/services/web-apps/mattermost.nix
- [ ] nixos/modules/services/web-servers/jboss/default.nix
- [ ] nixos/tests/taler/common/scripts.nix
- [ ] nixos/tests/tandoor-recipes-script-name.nix
- [ ] pkgs/build-support/docker/default.nix
- [ ] pkgs/by-name/ll/lldpd/package.nix
- [ ] pkgs/by-name/le/leafnode/package.nix
- [ ] pkgs/by-name/ex/exim/package.nix
