From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: s3cmd: ERROR: [SSL: CERTIFICATE_VERIFY_FAILED]
Date: Sat, 20 Jun 2015 07:27:44 +0000
Message-ID: <8431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8431
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I try to use s3cmd I get an error:

```
$ s3cmd ls s3://superjoe/
ERROR: [SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed (_ssl.c:590)
```

I verified that accessing my s3 account via a different program worked fine.

```
$ nixos-version 
15.06pre64030.e1af50c (Dingo)
```

config: https://github.com/andrewrk/dotfiles/blob/master/nixconfigs/configuration.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8431
