From: "Mayeu" <Mayeu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: The option `virtualisation.docker.storageDriver' is used but not defined.
Date: Sun, 13 Sep 2015 08:26:51 +0000
Message-ID: <9801.c139851034@nixpkgs.nixlore.dev>
In-Reply-To: <9801@nixpkgs.nixlore.dev>
References: <9801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9801#issuecomment-139851034
X-GitHub-Login: Mayeu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the default is `devicemapper`, was that on Archlinux, and from my previously working NixOS docker I have the devicemapper folder by default:

```
$ sudo ls /var/lib/docker 
containers
devicemapper
graph
init
linkgraph.db
repositories-devicemapper
tmp
trust
vfs
volumes
```
