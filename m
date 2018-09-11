From: "nikivdev" <nikivdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] watchexec: darwin support
Date: Tue, 11 Sep 2018 07:11:57 +0000
Message-ID: <46313.c420171365@nixpkgs.nixlore.dev>
In-Reply-To: <46313@nixpkgs.nixlore.dev>
References: <46313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46313#issuecomment-420171365
X-GitHub-Login: nikivdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> run the same check command

```
~/Documents/src/clones/nixpkgs watchexec
❯ nix-build -A watchexec.src --check
checking outputs of '/nix/store/lg5sa2bwasp43vhdxw5kaqav148gf3y6-source.drv'...

trying https://github.com/watchexec/watchexec/archive/1.9.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   126    0   126    0     0    142      0 --:--:-- --:--:-- --:--:--   142
100 30620    0 30620    0     0  20801      0 --:--:--  0:00:01 --:--:-- 20801
unpacking source archive /private/tmp/nix-build-source.drv-0/1.9.0.tar.gz
warning: rewriting hashes in '/nix/store/gh84q49b42kmj94290sswvgcxd648whn-source'; cross fingers
/nix/store/gh84q49b42kmj94290sswvgcxd648whn-source
```

Is that okay?
