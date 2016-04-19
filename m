From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: mirroring is bad
Date: Tue, 19 Apr 2016 09:51:12 +0000
Message-ID: <10026.c211830731@nixpkgs.nixlore.dev>
In-Reply-To: <10026@nixpkgs.nixlore.dev>
References: <10026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10026#issuecomment-211830731
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on `release-16.03`:

```
$ nix-build -A texlive.inconsolata.pkgs
these derivations will be built:
  /nix/store/3mxcadhfp2i9s3yg9ac4absayhlmwilj-inconsolata.tar.xz.drv
  /nix/store/ivwljy48ir816b77f0xryywms49885ql-inconsolata.doc.tar.xz.drv
  /nix/store/q8vwz3ha6vn6kb13ri2cdsb85xzl5wh6-texlive-inconsolata.doc-1.05.drv
  /nix/store/wybn09p6d0ppwbrkavjbq6qyksaqrpvs-texlive-inconsolata-1.05.drv
building path(s) ‘/nix/store/fqlx6hxj9mh8v0r3qwyz3lg6ib7hj31z-inconsolata.doc.tar.xz’
building path(s) ‘/nix/store/h28lfjmqvhdgf0fcq93k8jlhhalckrnz-inconsolata.tar.xz’

trying http://ftp.math.utah.edu/pub/tex/historic/systems/texlive/2015/tlnet-final/archive/inconsolata.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
trying http://ftp.math.utah.edu/pub/tex/historic/systems/texlive/2015/tlnet-final/archive/inconsolata.doc.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  202k  100  202k    0     0  38007      0  0:00:05  0:00:05 --:--:-- 51468
output path ‘/nix/store/h28lfjmqvhdgf0fcq93k8jlhhalckrnz-inconsolata.tar.xz’ has md5 hash ‘40ea9f65895093fbde95821dc91fc3b1’ when ‘bc05ffdf9f18ab61d8d5972023c0ff02’ was expected
cannot build derivation ‘/nix/store/wybn09p6d0ppwbrkavjbq6qyksaqrpvs-texlive-inconsolata-1.05.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/wybn09p6d0ppwbrkavjbq6qyksaqrpvs-texlive-inconsolata-1.05.drv’ failed
```
