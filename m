From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: added groups kvm, render
Date: Fri, 17 Aug 2018 03:31:05 +0000
Message-ID: <45083.c413747752@nixpkgs.nixlore.dev>
In-Reply-To: <45083@nixpkgs.nixlore.dev>
References: <45083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45083#issuecomment-413747752
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a rebuild and a reboot:

```
$ ls -l /dev/kvm
crw-rw-rw- 1 root kvm 10, 232 Aug 17 05:29 /dev/kvm

```

That should be ok?
