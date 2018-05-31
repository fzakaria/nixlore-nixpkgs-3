From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] procps-ng: 3.3.12 -> 3.3.15
Date: Thu, 31 May 2018 20:42:12 +0000
Message-ID: <41326.c393672888@nixpkgs.nixlore.dev>
In-Reply-To: <41326@nixpkgs.nixlore.dev>
References: <41326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41326#issuecomment-393672888
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get some strange download problem
```
these derivations will be built:
  /nix/store/wkclaf1jliv18li7rwsyrbiixyw6nwqn-procps-ng-3.3.15.tar.xz.drv
  /nix/store/35p59fh2z2p10l3pc4jiw1ac9is20i22-procps-3.3.15.drv
building path(s) ‘/nix/store/x4766ppwlqp09qq94d30bs5v4qknrr6a-procps-ng-3.3.15.tar.xz’

trying http://downloads.sourceforge.net/procps-ng/procps-ng-3.3.15.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100   746  100   746    0     0   1497      0 --:--:-- --:--:-- --:--:--     0
output path ‘/nix/store/x4766ppwlqp09qq94d30bs5v4qknrr6a-procps-ng-3.3.15.tar.xz’ has sha256 hash ‘1vc97w0kvchxzlf0v7nn1fzx7pi0ih29cdqd6r7rg1y6parqa6i5’ when ‘0r84kwa5fl0sjdashcn4vh7hgfm7ahdcysig3mcjvpmkzi7p9g8h’ was expected
cannot build derivation ‘/nix/store/35p59fh2z2p10l3pc4jiw1ac9is20i22-procps-3.3.15.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/35p59fh2z2p10l3pc4jiw1ac9is20i22-procps-3.3.15.drv’ failed
```
