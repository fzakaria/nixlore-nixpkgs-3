From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipse: 19.09 -> 19.12
Date: Fri, 03 Jan 2020 02:31:56 +0000
Message-ID: <76149.c570439157@nixpkgs.nixlore.dev>
In-Reply-To: <76149@nixpkgs.nixlore.dev>
References: <76149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76149#issuecomment-570439157
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is failing for me with:

```
hash mismatch in fixed-output derivation '/nix/store/vds9fv83fs9mnah6n6d86afhbxdbs8q9-source':
  wanted: sha256:16c5v59mkb0cyfhf2475ds1ajma65bhqfxjr6v59hianqxq9h9la
  got:    sha256:1c2a23qviv58xljpq3yb37ra8cqw7jh52hmzqlg1nij2sdxb6hm5
```

That's the hash for https://www.eclipse.org/downloads/download.php?r=1&nf=1&file=/eclipse/downloads/drops4/R-4.14-201912100610/org.eclipse.jdt-4.14.zip
