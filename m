From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.openssh.permitRootLogin = "no" does nothing
Date: Fri, 09 Oct 2015 15:22:45 +0000
Message-ID: <10294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10294
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I put

```
services.openssh.permitRootLogin = "no";
```

into my `configuration.nix` expecting it to disable root logins, according to the documentation, but root logins are not disabled.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10294
