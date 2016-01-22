From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can not gpg-sign git commits as git doesn't find `gpg`
Date: Fri, 22 Jan 2016 17:54:45 +0000
Message-ID: <12551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12551
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whenever I use GPG, I use `gpg2` on the commandline. I have to do this with `gpg21` _and_ `gpg` installed. git does not find the `gpg` command and therefor I cannot sign my commits.
``` bash
$ git commit a -S<my GPG signing-key ID>
error: cannot run gpg: No such file or directory
error: konnte gpg nicht ausführen
fatal: Fehler beim Schreiben des Commit-Objektes.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12551
