From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libblockdev: add gptfdisk as a dependency
Date: Thu, 06 Jun 2019 20:57:23 +0000
Message-ID: <62757.r246811729@nixpkgs.nixlore.dev>
In-Reply-To: <62757@nixpkgs.nixlore.dev>
References: <62757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62757#pullrequestreview-246811729
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Just a 1M size increase:

```ShellSession
$ nix path-info -f https://github.com/lightbulbjim/nixpkgs/archive/libblockdev-sgdisk.tar.gz -S libblockdev
/nix/store/p8wi7jmzx690ycfab0fkskv4mha4wdgp-libblockdev-2.20	  258715416
$ nix path-info -f https://github.com/NixOS/nixpkgs-channels/archive/nixos-unstable.tar.gz -S libblockdev
/nix/store/5rajvy6hjj10r4la6j1p4gjlp50vsbck-libblockdev-2.20	  257905504a
```

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
