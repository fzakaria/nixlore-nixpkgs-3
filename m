From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: google-chrome-beta: fails to run due to missing libgtk-3.so.0
Date: Sat, 08 Jul 2017 16:03:16 +0000
Message-ID: <27241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27241
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I can't run `google-chrome-beta` (google-chrome-beta-59.0.3071.47) because of the following error:

```
/nix/store/5v3yy53mczjq3qpxixfaghr0wjxjsa4v-google-chrome-beta-59.0.3071.47/share/google/chrome-beta/google-chrome-beta: error while loading shared libraries: libgtk-3.so.0: cannot open shared object file: No such file or directory
```


### Steps to reproduce

```
nix-env -i google-chrome-beta
google-chrome-beta
```

## Technical details

* System: `17.03.1482.1b57bf274a (Gorilla)`
* Nix version: `nix-env (Nix) 1.11.11`
* Nixpkgs version: `"17.03.1482.1b57bf274a"`
* Sandboxing enabled: `build-use-sandbox = false`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27241
