From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zathura: cannot open links
Date: Wed, 16 Oct 2019 20:31:05 +0000
Message-ID: <71249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71249
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After my last nixos update (I'm on nixos-unstable) I cannot open hyperlinks anymore with zathura, I get this error on the console: 
```
xdg-open: no method available for opening 'http://www.amazon.com/'
```

**To Reproduce**
Steps to reproduce the behavior:
1. Open a pdf with an hyperlink, e.g.: https://www.southcentralric.org/Downloads/Dos%20and%20Donts%20of%20ADA%20Compliant%20Hyperlinks.pdf
2. Try to open the link (press `f` and then `1`)
3. Nothing happens and there are some errors on the console



**Additional context**
Some months ago, I fixed the same issue on this PR:
https://github.com/NixOS/nixpkgs/pull/57291
but this time looks like the issue is cause for other reason and I don't know how to fix it

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.78, NixOS, 20.03.git.94500c9 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos-16.09.1787.e1874d0"`
 - nixpkgs: `/etc/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71249
