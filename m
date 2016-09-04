From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git push: signing failed: agent refused operation
Date: Sun, 04 Sep 2016 15:59:33 +0000
Message-ID: <18293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18293
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ git push
Everything up-to-date
sign_and_send_pubkey: signing failed: agent refused operation
Permission denied (publickey).
fatal: Could not read from remote repository.

Please make sure you have the correct access rights
and the repository exists.
```

This happens after upgrading to 16.09. Have to read the changelog probably to fix this ^^.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18293
