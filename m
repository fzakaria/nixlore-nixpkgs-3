From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam-run build failure on master
Date: Sun, 29 May 2016 18:14:11 +0000
Message-ID: <15811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15811
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps to reproduce

On git master (51f479465c22de490fe0e55ae6ae41cade6f771a):

```
$ nix-build -A steam-run
these derivations will be built:
  /nix/store/cb3vzgacl9m0qqxcmncgdyg1cz0bbx5w-steam-run-fhs.drv
  /nix/store/7935sgyznqn20r2awa9av19zjh2ii7vf-steam-run.drv
building path(s) ‘/nix/store/6x00vk76ysgj5d5bf8c6jqsfcy6q5lsj-steam-run-fhs’
cp: missing destination file operand after 'lib64/'
Try 'cp --help' for more information.
builder for ‘/nix/store/cb3vzgacl9m0qqxcmncgdyg1cz0bbx5w-steam-run-fhs.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/7935sgyznqn20r2awa9av19zjh2ii7vf-steam-run.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/7935sgyznqn20r2awa9av19zjh2ii7vf-steam-run.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15811
