From: "jxy" <jxy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: http://www.netlib.org/blas/blas.tgz hash mismatch
Date: Fri, 16 Oct 2015 16:24:33 +0000
Message-ID: <10420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10420
X-GitHub-Login: jxy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated using `nix-channel --update`

```
trying http://www.netlib.org/blas/blas.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   98k  100   98k    0     0   698k      0 --:--:-- --:--:-- --:--:--  720k
output path ‘/sandbox/nix/store/7k42kv1kf533s596nwwahspxwbls25dg-blas.tgz’ should have sha256 hash ‘1d931d91byv2svydpj2ipjh1f2sm1h9ns8ik2w5fwaa8qinxz1za’, instead has ‘096a3apnh899abjymjjg8m34hncagkzp9qxw08cms98g71fpfzgg’
cannot build derivation ‘/sandbox/nix/store/myxyjpxpjjqx1wda5j9q45qqx1z32kjz-blas-20110419.drv’: 1 dependencies couldn't be built
```

I though most of the packages have moved on to openblas, what is pulling in this package?  How would I find out?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10420
