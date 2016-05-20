From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Just strip everything by default, fully tested version :-)
Date: Fri, 20 May 2016 09:14:23 +0000
Message-ID: <15339.c220556177@nixpkgs.nixlore.dev>
In-Reply-To: <15339@nixpkgs.nixlore.dev>
References: <15339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15339#issuecomment-220556177
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example log:

```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6c348l0k96kxybv91xd2j75vw81f0rnn-linux-config-4.4.10
Stripping (with flags -S) the file /nix/store/6c348l0k96kxybv91xd2j75vw81f0rnn-linux-config-4.4.10.
builder for ‘/nix/store/x0fb8bzc5905bnn27v6zxx9lmafm9gb9-linux-config-4.4.10.drv’ failed with exit code 1
```
