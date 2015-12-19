From: "garrison" <garrison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmtouch -> 1.0.2
Date: Sat, 19 Dec 2015 12:33:33 +0000
Message-ID: <11664.c165981683@nixpkgs.nixlore.dev>
In-Reply-To: <11664@nixpkgs.nixlore.dev>
References: <11664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11664#issuecomment-165981683
X-GitHub-Login: garrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, I fear that now people are being left behind anyway, as the version resolver considers the old `git-20150310` to be an upgrade over the newer package, `1.0.2`.

```
$ nix-env -u --dry-run
(dry run; not doing anything)
upgrading ‘vmtouch-git-1.0.2’ to ‘vmtouch-git-20150310’
these paths will be fetched (0.01 MiB download, 0.03 MiB unpacked):
  /nix/store/kddr5cfxasph75s1a1w9hhc7acdkb85h-vmtouch-git-20150310
```
