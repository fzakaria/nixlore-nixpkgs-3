From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite: make systemd create /run directory for us
Date: Sat, 04 Aug 2018 12:06:34 +0000
Message-ID: <44392.c410445005@nixpkgs.nixlore.dev>
In-Reply-To: <44392@nixpkgs.nixlore.dev>
References: <44392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44392#issuecomment-410445005
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange, on my system the test completes successfully:

```
$ nix-build nixos/release.nix -A tests.graphite.x86_64-linux
/nix/store/pxc72magi4ym56w0m6cfdqkvgnilsg2d-vm-test-run-graphite
```
