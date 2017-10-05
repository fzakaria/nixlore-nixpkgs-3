From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devpi-client: 2.7.0 -> 3.1.0rc1
Date: Thu, 05 Oct 2017 10:52:55 +0000
Message-ID: <30082.c334430451@nixpkgs.nixlore.dev>
In-Reply-To: <30082@nixpkgs.nixlore.dev>
References: <30082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30082#issuecomment-334430451
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For a quick test I'm using
```
nix-env -f . -qaP --meta --json --drv-path --show-trace >/dev/null
```

It might be also nice to run something like
```
./maintainers/scripts/rebuild-amount.sh $(git merge-base HEAD master)
```
