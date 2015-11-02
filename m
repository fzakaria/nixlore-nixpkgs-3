From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hydra.nixos.org serves broken manifests
Date: Mon, 02 Nov 2015 08:49:47 +0000
Message-ID: <10783.c152957347@nixpkgs.nixlore.dev>
In-Reply-To: <10783@nixpkgs.nixlore.dev>
References: <10783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10783#issuecomment-152957347
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hydra.nixos.org` serves broken manifest files:

```
nix-pull http://hydra.nixos.org/jobset/nixpkgs/trunk/channel/latest/MANIFEST
```

After you've pulled one of those, the Nix store is in an inconsistest state, which results -- among other things -- in the error above.
