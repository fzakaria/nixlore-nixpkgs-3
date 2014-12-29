From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nmap install fails
Date: Mon, 29 Dec 2014 18:18:11 +0000
Message-ID: <5503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5503
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
building install-nse
/nix/store/h7pdqx7h1di2fk1qc4z7zj7vlx48si72-coreutils-8.23/bin/install -c -d /nix/store/bxr61i0nw7jq51cqjfwh1k2fyiflcyls-nmap-6.47/share/nmap/scripts
/nix/store/h7pdqx7h1di2fk1qc4z7zj7vlx48si72-coreutils-8.23/bin/install -c -d /nix/store/bxr61i0nw7jq51cqjfwh1k2fyiflcyls-nmap-6.47/share/nmap/nselib
(cd /nix/store/bxr61i0nw7jq51cqjfwh1k2fyiflcyls-nmap-6.47/share/nmap/scripts && rm -f anonFTP.nse ASN.nse asn-to-prefix.nse brutePOP3.nse bruteTelnet.nse chargenTest.nse daytimeTest.nse dns-safe-recursion-port.nse dns-safe-recursion-txid.nse dns-test-open-recursion.nse domino-enum-passwords.nse echoTest.nse ftpbounce.nse HTTPAuth.nse HTTP_open_proxy.nse HTTPpasswd.nse HTTPtrace.nse iax2Detect.nse ircServerInfo.nse ircZombieTest.nse mac-geolocation.nse MSSQLm.nse MySQLinfo.nse netbios-smb-os-discovery.nse nfs-acls.nse nfs-dirlist.nse popcapa.nse PPTPversion.nse promiscuous.nse RealVNC_auth_bypass.nse ripeQuery.nse robots.nse showHTMLTitle.nse showHTTPVersion.nse showOwner.nse showSMTPVersion.nse showSSHVersion.nse skype_v2-version.nse smb-enumdomains.nse smb-enumsessions.nse smb-enumshares.nse smb-enumusers.nse smb-serverstats.nse smb-systeminfo.nse SMTPcommands.nse SMTP_openrelay_test.nse smtp-check-vulns.nse SNMPcommunitybrute.nse SNMPsysdescr.nse SQLInject.nse SSH-hostkey.nse SSHv1-support.nse SSLv2-support.nse strangeSMTPport.nse UPnP-info.nse xamppDefaultPass.nse zoneTrans.nse db2-info.nse db2-brute.nse html-title.nse robots.txt.nse xmpp.nse sql-injection.nse http-robtex-reverse-ip.nse)
/nix/store/h7pdqx7h1di2fk1qc4z7zj7vlx48si72-coreutils-8.23/bin/install -c -c -m 644 nse_main.lua /nix/store/bxr61i0nw7jq51cqjfwh1k2fyiflcyls-nmap-6.47/share/nmap/
/nix/store/h7pdqx7h1di2fk1qc4z7zj7vlx48si72-coreutils-8.23/bin/install -c -c -m 644 scripts/script.db scripts/*.nse /nix/store/bxr61i0nw7jq51cqjfwh1k2fyiflcyls-nmap-6.47/share/nmap/scripts
/nix/store/h7pdqx7h1di2fk1qc4z7zj7vlx48si72-coreutils-8.23/bin/install -c -c -m 644 nselib/*.lua nselib/*.luadoc /nix/store/bxr61i0nw7jq51cqjfwh1k2fyiflcyls-nmap-6.47/share/nmap/nselib
/nix/store/h7pdqx7h1di2fk1qc4z7zj7vlx48si72-coreutils-8.23/bin/install -c -d /nix/store/bxr61i0nw7jq51cqjfwh1k2fyiflcyls-nmap-6.47/share/nmap/nselib/data
for f in `find nselib/data -name .svn -prune -o -type d -print`; do \
    /nix/store/h7pdqx7h1di2fk1qc4z7zj7vlx48si72-coreutils-8.23/bin/install -c -d /nix/store/bxr61i0nw7jq51cqjfwh1k2fyiflcyls-nmap-6.47/share/nmap/$f; \
done
for f in `find nselib/data -name .svn -prune -o -type f -print`; do \
    /nix/store/h7pdqx7h1di2fk1qc4z7zj7vlx48si72-coreutils-8.23/bin/install -c -c -m 644 $f /nix/store/bxr61i0nw7jq51cqjfwh1k2fyiflcyls-nmap-6.47/share/nmap/$f; \
done
building install-ncat
make[1]: Entering directory `/tmp/nix-build-nmap-6.47.drv-0/nmap-6.47/ncat'
building install
Installing Ncat
../shtool mkdir -f -p -m 755 /nix/store/bxr61i0nw7jq51cqjfwh1k2fyiflcyls-nmap-6.47/bin /nix/store/bxr61i0nw7jq51cqjfwh1k2fyiflcyls-nmap-6.47/share/man/man1
/nix/store/h7pdqx7h1di2fk1qc4z7zj7vlx48si72-coreutils-8.23/bin/install -c -c -m 755 ncat /nix/store/bxr61i0nw7jq51cqjfwh1k2fyiflcyls-nmap-6.47/bin/ncat
/nix/store/a30jck48ql11n55f148ayj4q933k3085-binutils-2.23.1/bin/strip -x /nix/store/bxr61i0nw7jq51cqjfwh1k2fyiflcyls-nmap-6.47/bin/ncat
if [ -n "certs/ca-bundle.crt" ]; then \
    ../shtool mkdir -f -p -m 755 /nix/store/bxr61i0nw7jq51cqjfwh1k2fyiflcyls-nmap-6.47/share/ncat; \
    /nix/store/h7pdqx7h1di2fk1qc4z7zj7vlx48si72-coreutils-8.23/bin/install -c -c -m 644 certs/ca-bundle.crt /nix/store/bxr61i0nw7jq51cqjfwh1k2fyiflcyls-nmap-6.47/share/ncat/; \
fi
/nix/store/h7pdqx7h1di2fk1qc4z7zj7vlx48si72-coreutils-8.23/bin/install -c -c -m 644 docs/ncat.1 /nix/store/bxr61i0nw7jq51cqjfwh1k2fyiflcyls-nmap-6.47/share/man/man1/ncat.1
make[1]: Leaving directory `/tmp/nix-build-nmap-6.47.drv-0/nmap-6.47/ncat'
building install-nping
make[1]: Entering directory `/tmp/nix-build-nmap-6.47.drv-0/nmap-6.47/nping'
building install-nping
/nix/store/h7pdqx7h1di2fk1qc4z7zj7vlx48si72-coreutils-8.23/bin/install -c -d /nix/store/bxr61i0nw7jq51cqjfwh1k2fyiflcyls-nmap-6.47/bin /nix/store/bxr61i0nw7jq51cqjfwh1k2fyiflcyls-nmap-6.47/share/man/man1
/nix/store/h7pdqx7h1di2fk1qc4z7zj7vlx48si72-coreutils-8.23/bin/install -c -c -m 755 nping /nix/store/bxr61i0nw7jq51cqjfwh1k2fyiflcyls-nmap-6.47/bin/nping
/nix/store/a30jck48ql11n55f148ayj4q933k3085-binutils-2.23.1/bin/strip -x /nix/store/bxr61i0nw7jq51cqjfwh1k2fyiflcyls-nmap-6.47/bin/nping
/nix/store/h7pdqx7h1di2fk1qc4z7zj7vlx48si72-coreutils-8.23/bin/install -c -c -m 644 docs/nping.1 /nix/store/bxr61i0nw7jq51cqjfwh1k2fyiflcyls-nmap-6.47/share/man/man1/
building install
NPING SUCCESSFULLY INSTALLED
make[1]: Leaving directory `/tmp/nix-build-nmap-6.47.drv-0/nmap-6.47/nping'
building install
NMAP SUCCESSFULLY INSTALLED
/nix/store/6ybr6bxna77j4ci1djz4gb8rp2c9zi9p-stdenv/setup: line 68: toPythonPath: command not found
/nix/store/6ybr6bxna77j4ci1djz4gb8rp2c9zi9p-stdenv/setup: line 68: wrapProgram: command not found
builder for ‘/nix/store/7fi61ky0c01v37bi244s50sl307kk197-nmap-6.47.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/1jc4h6fdr765g1fwx2imfpn3ng2d5sbl-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/5frni6x9ma3447s2fv1r9a6aav1yv6jn-nixos-15.05.git.a182208.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/5frni6x9ma3447s2fv1r9a6aav1yv6jn-nixos-15.05.git.a182208.drv’ failed
```

cc @thoughtpolice

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5503
