From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: update to 227
Date: Fri, 27 Nov 2015 20:07:09 +0000
Message-ID: <6671.c160198737@nixpkgs.nixlore.dev>
In-Reply-To: <6671@nixpkgs.nixlore.dev>
References: <6671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6671#issuecomment-160198737
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Boom:
```
a@otacon> systemctl --version
systemd 227
+PAM -AUDIT -SELINUX +IMA -APPARMOR -SMACK -SYSVINIT +UTMP -LIBCRYPTSETUP +GCRYPT -GNUTLS +ACL +XZ -LZ4 +SECCOMP +BLKID -ELFUTILS +KMOD -IDN

a@otacon> cat /etc/issue

<<< Welcome to NixOS 16.03.git.882344e (\m) - \l >>>

a@otacon>
```
Many thanks to @edolstra - closing this now...
