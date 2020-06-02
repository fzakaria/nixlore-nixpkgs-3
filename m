From: "jm2dev" <jm2dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesos is broken
Date: Tue, 02 Jun 2020 15:43:13 +0000
Message-ID: <78557.c637635917@nixpkgs.nixlore.dev>
In-Reply-To: <78557@nixpkgs.nixlore.dev>
References: <78557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78557#issuecomment-637635917
X-GitHub-Login: jm2dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, this issue is blocking me to install apache spark on nixos 20.03

```
nix-env -iA nixos.spark
```

reports:

```
builder for '/nix/store/0vmfh847hyv1lilfbm0vy3l724jckx5f-mesos-1.4.1.drv' failed with exit code 1
cannot build derivation '/nix/store/57sm5l5j5ffbnkh088vf15k3l96i8bfz-spark-2.4.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/57sm5l5j5ffbnkh088vf15k3l96i8bfz-spark-2.4.4.drv' failed
```
