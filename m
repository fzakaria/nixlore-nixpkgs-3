From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-postgres-exporter: 0.6.0 -> 0.7.0, run tests
Date: Fri, 01 Nov 2019 00:58:53 +0000
Message-ID: <72392.c548625746@nixpkgs.nixlore.dev>
In-Reply-To: <72392@nixpkgs.nixlore.dev>
References: <72392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72392#issuecomment-548625746
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested the package successfully. But do you have an idea why this is failing on darwin:

```
unpacking source archive /private/tmp/nix-build-source.drv-0/v0.7.0.tar.gz
hash mismatch in fixed-output derivation '/nix/store/25iw7jbx5whb5vih2jsmghbv2sj5hagr-source':
  wanted: sha256:0xi61090kmkp1cid3hx00csfa4w8nvaw8ky0w004czwqlyids6jg
  got:    sha256:0djcbika320imygyvxb98k87hy0sfn7y36ba9h4zrx6pan4gylbk
```
