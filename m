From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl --user stopped working
Date: Mon, 07 Dec 2015 05:26:48 +0000
Message-ID: <11480.c162415350@nixpkgs.nixlore.dev>
In-Reply-To: <11480@nixpkgs.nixlore.dev>
References: <11480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11480#issuecomment-162415350
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hrdinka 

```
$ journalctl --boot | grep unmount
déc. 06 14:59:04 luz3 systemd[5833]: Failed unmounting /home.
déc. 06 14:59:04 luz3 systemd[5833]: Failed unmounting /dev/hugepages.
déc. 06 14:59:04 luz3 systemd[5833]: Failed unmounting /run/keys.
[...]
```
