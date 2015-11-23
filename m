From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam cannot be installed (master)
Date: Mon, 23 Nov 2015 15:04:57 +0000
Message-ID: <11227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11227
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While doing a `nixos-rebuild switch --upgrade` using a checkout of master (head at cbf30d2bc912b9aa1498a8fbdf2e434ced8d5f03), I got the following error:

```
cp: cannot create directory 'include/include': Permission denied
builder for ‘/nix/store/mjvksva8h08qs88vb5w2i71k0pfh0c9b-steam-fhs.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/m468hxsvsnmviqn92mlf64kgs7767ck3-steam.drv’: 1 dependencies couldn't be built
```

cc @abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11227
