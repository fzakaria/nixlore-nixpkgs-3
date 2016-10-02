From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: K3b doesn't work
Date: Sun, 02 Oct 2016 09:29:55 +0000
Message-ID: <19154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19154
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Hello! I'm trying to write files to a CD and getting error:

```
cdrecord has no permission to open the device
You may use K3bsetup to solve this problem
```

Running K3bsetup results in `/home/foobar/.nix-profile/bin/k3bsetup: line 16: kcmshell4: command not found`.

For example 1 month ago k3b worked 100%.
### Steps to reproduce

`nix-env -i k3b`
## Technical details
- System: (NixOS: `17.03pre92039.adfcc2d`)

cc @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19154
