From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: octave: gnuplot graphics toolkit missing
Date: Mon, 24 Sep 2018 09:34:31 +0000
Message-ID: <47265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47265
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Octave do not provide the graphics toolkit "gnuplot".

### Steps to reproduce
```
$ nix-shell -p octave
$ octave --eval 'available_graphics_toolkits()'
ans =
{
  [1,1] = fltk
}
```

## Technical details
- system: `"x86_64-linux"`
- host os: `Linux 4.14.71, NixOS, 18.03pre133245 (Impala)`
- multi-user?: `yes`
- sandbox: `relaxed`
- version: `nix-env (Nix) 2.1pre6338_45bcf541`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47265
