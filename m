From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode is broken
Date: Fri, 22 Apr 2016 10:25:31 +0000
Message-ID: <14890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14890
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

VS Code installed from master doesn't run.

```
$ code
code: error while loading shared libraries: libpangocairo-1.0.so.0: cannot open shared object file: No such file or directory
```

@abbradar I saw you made some changes to atom and removed buildEnv, maybe that also needs to be done here? vscode uses a copy of the atom buildEnv.

Also cc @mucaho 
### Steps to reproduce

Install `vscode` from master.
## Technical details
- System: NixOS unstable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14890
