From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unzip support in the generic builder
Date: Sat, 09 Aug 2014 10:13:51 +0000
Message-ID: <3502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3502
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generic builder [has support for `.zip`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh#L458), but `unzip` is not in path by default.

```
/nix/store/kf8rnvkprmcxyh5s7ssg0iw51z5cyvn9-stdenv/setup: line 466: unzip: command not found
```

I feel that having to add `unzip` to `buildInputs` by hands in this case isn’t quite right.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3502
