From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-timesyncd.service fails during 19.03 -> 19.09 upgrade
Date: Mon, 23 Sep 2019 09:47:15 +0000
Message-ID: <69258.c534030279@nixpkgs.nixlore.dev>
In-Reply-To: <69258@nixpkgs.nixlore.dev>
References: <69258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69258#issuecomment-534030279
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer I'm seeing the exact same issue on transition 19.03 -> 19.09.
`systemd` version is `243`, so doesn't look like it's fixed:
```
$ systemctl --version             
systemd 243 (243)
+PAM +AUDIT -SELINUX +IMA +APPARMOR +SMACK -SYSVINIT +UTMP -LIBCRYPTSETUP +GCRYPT -GNUTLS +ACL +XZ +LZ4 +SECCOMP +BLKID -ELFUTILS +KMOD +IDN2 -IDN +PCRE2 default-hierarchy=hybrid
```
