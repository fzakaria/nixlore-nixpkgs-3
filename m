From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Spotify: error while loading shared libraries: libxcb.so.1
Date: Wed, 29 Mar 2017 15:57:35 +0000
Message-ID: <24448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24448
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
$ spotify
/run/current-system/sw/bin/spotify: error while loading shared libraries: libxcb.so.1: cannot open shared object file: No such file or directory
```

## Technical details
Unstable (09c91f5fea73746c2ea85b37834e7ec450923d18) and master (35dfdc9277511351cb757317e9cac0dc47473596).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24448
