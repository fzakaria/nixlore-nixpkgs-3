From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra build failure: fclones
Date: Mon, 28 Dec 2026 22:14:49 +0000
Message-ID: <608075.c8166029628@nixpkgs.nixlore.dev>
In-Reply-To: <608075@nixpkgs.nixlore.dev>
References: <608075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608075#issuecomment-8166029628
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Failed to list extended attributes of /build/source/fclones/target/test/dedupe/reflink_test/file_2: Operation not supported (os error 95)" }
```
This is just a guess, but do you run ZFS or use the `noxattr` mount option for some reason?
https://openzfs.github.io/openzfs-docs/man/v2.4/7/zfsprops.7.html#xattr
