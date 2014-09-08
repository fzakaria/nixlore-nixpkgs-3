From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchgit: support specifying location of public keys for ssh transport
Date: Mon, 08 Sep 2014 19:23:25 +0000
Message-ID: <4004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4004
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow up on #1923:

Currently using ssh urls for fetchgit results into:

```

Could not create directory '/var/empty/.ssh'.
Host key verification failed.
fatal: Could not read from remote repository.

Please make sure you have the correct access rights
and the repository exists.
Could not create directory '/var/empty/.ssh'.
Host key verification failed.
```

Maybe fetchgit should grow an extra parameters?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4004
