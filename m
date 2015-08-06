From: "cbpark" <cbpark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsl: fix sha256 of the patch
Date: Thu, 06 Aug 2015 08:22:18 +0000
Message-ID: <9143.c128287883@nixpkgs.nixlore.dev>
In-Reply-To: <9143@nixpkgs.nixlore.dev>
References: <9143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9143#issuecomment-128287883
X-GitHub-Login: cbpark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it seems to be unstable. If I build it locally, the output is

```
building path(s) ‘/nix/store/b9yyjvq1fqvihq3lykdf8grca207ikqq-bug-39055.patch’

trying http://git.savannah.gnu.org/cgit/gsl.git/patch/?id=9cc12d0377
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1181  100  1181    0     0    434      0  0:00:02  0:00:02 --:--:--   592
output path ‘/nix/store/b9yyjvq1fqvihq3lykdf8grca207ikqq-bug-39055.patch’ should have sha256 hash ‘1bmrmihi28cly9g9pq54kkix2jy59y7cd7h5fw4v1c7h5rc2qvs8’, instead has ‘0mdqa9w1p6cmli6976v4wi0sw9r4p5prkj7lzfd1877wk11c9c73’
cannot build derivation ‘/nix/store/wp3jvzd4v8x6ir7gy83rqj5hc3qizxg9-gsl-1.16.drv’: 1 dependencies couldn't be built
```
