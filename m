From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git and magit complain about SSL certs
Date: Tue, 19 Jul 2016 15:19:00 +0000
Message-ID: <17109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17109
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After an upgrade to unstable git and magit (emacs git plugin) stopped working with the messsage:

```
fatal: unable to access 'https://github.com/magnetophon/nixpkgs.git/': SSL certificate problem: unable to get local issuer certificate
```

I could work around it by installing cacerts and pointing git to it.

As requested by @layus in #8247, I'm making this a new issue.
## Technical details
- System: 16.09.git.7dbe981
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre85931.125ffff

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17109
