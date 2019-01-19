From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs master currently fails to build stdenv
Date: Sat, 19 Jan 2019 15:25:52 +0000
Message-ID: <54327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54327
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running nixos-rebuild on the latest nixpkgs master, the following error message is output
```
building '/nix/store/yhd3kly8gxlpcw69x20qdqvwzw7k6z88-bootstrap-stage0-binutils-wrapper.drv'...
unpacking sources
/nix/store/5kl50dlpxi8cb90vjb95rk2ck26p7zmd-bootstrap-stage0-stdenv-linux/setup: line 1302: $'\r': command not found
builder for '/nix/store/yhd3kly8gxlpcw69x20qdqvwzw7k6z88-bootstrap-stage0-binutils-wrapper.drv' failed with exit code 127
cannot build derivation '/nix/store/k6fn437ag7brsgajp04nfc6w6grxyyzl-bootstrap-stage1-gcc-wrapper.drv': 1 dependencies couldn't be built
```

Haven't yet bisected, will when I get the chance

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54327
