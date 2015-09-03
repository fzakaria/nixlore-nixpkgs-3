From: "cheecheeo" <cheecheeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] texlive/moderntimeline: 0.8 -> 0.9
Date: Thu, 03 Sep 2015 21:45:03 +0000
Message-ID: <9647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9647
X-GitHub-Login: cheecheeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before:

```
% nix-env --file $NIXPKGS -iA texLiveFull
replacing old ‘texlive-full’
installing ‘texlive-full’
these derivations will be built:
  /nix/store/qljxmyvigspy373fyb72znc4jq2pwz0c-moderntimeline.zip.drv
  /nix/store/ry75pi265pd23vvskzi9d0hyi2z5jnx4-moderntimeline-0.8.drv
  /nix/store/x3iqg14dyab40n0z1rpx4bqfi3sz53cw-TeXLive-linkdir.drv
building path(s) ‘/nix/store/in98i5f7sy9za0hnq81zpbhwix3h54fa-moderntimeline.zip’

trying http://www.ctan.org/tex-archive/macros/latex/contrib/moderntimeline.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100   353  100   353    0     0    453      0 --:--:-- --:--:-- --:--:--     0
100  184k  100  184k    0     0   167k      0  0:00:01  0:00:01 --:--:--  167k
output path ‘/nix/store/in98i5f7sy9za0hnq81zpbhwix3h54fa-moderntimeline.zip’ should have sha256 hash ‘0y2m0qd0izrfjcwrmf3nvzkqmrhkdhzbv29s4c0knksdnfgcchc8’, instead has ‘155c3m9qk8pzbkvy60pan5byfzf1wn6pd43fq7k3732g9zjzrsak’
cannot build derivation ‘/nix/store/ry75pi265pd23vvskzi9d0hyi2z5jnx4-moderntimeline-0.8.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/x3iqg14dyab40n0z1rpx4bqfi3sz53cw-TeXLive-linkdir.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/x3iqg14dyab40n0z1rpx4bqfi3sz53cw-TeXLive-linkdir.drv’ failed
```

After:

```
% nix-env --file $NIXPKGS -iA texLiveFull
replacing old ‘texlive-full’
installing ‘texlive-full’
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9647
base-commit: b716673f971311c40cd037c95860ea36c6e9ff2c
