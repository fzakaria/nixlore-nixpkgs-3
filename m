From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mosh fails to build when installing bash completions
Date: Thu, 23 Apr 2020 21:38:17 +0000
Message-ID: <85893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85893
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.
The `mosh` package fails to build. It errors out during the installation of bash completions with "Permissions denied".

```
/nix/store/ca9mkrf8sa8md8pv61jslhcnfk9mmg4p-coreutils-8.31/bin/install: cannot create regular file '/nix/store/9w74w172vnlm6x6pg5cdd86mnq3rmvbb-bash-completion-2.10/share/bash-completion/completions/mosh': Permission denied
```

**To Reproduce**
Steps to reproduce the behavior:
1. nix-build -A mosh

**Expected behavior**
Successful build

**Notify maintainers**
@viric 

**Metadata**
on  324dd670139e8e9e8b8612750c679f3fd210a298

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: mosh
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85893
