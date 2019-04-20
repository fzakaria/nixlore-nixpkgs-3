From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: oraclejdk: 404 on download
Date: Sat, 20 Apr 2019 10:20:48 +0000
Message-ID: <59761.c485086317@nixpkgs.nixlore.dev>
In-Reply-To: <59761@nixpkgs.nixlore.dev>
References: <59761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59761#issuecomment-485086317
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS, unstable channel.

```
% nix-env -iA nixos.oraclejdk                                                                                                                                                                                                  ~
trace: warning: Public updates for Oracle Java SE 8 released after January 2019 will not be available for business, commercial or production use without a commercial license. See https://java.com/en/download/release_notice.jsp for more information.
installing 'oraclejdk-8u201'
these derivations will be built:
  /nix/store/lqzrm5bg1dgcjbmrrfwqh13na8xihr58-jdk-8u201-linux-x64.tar.gz.drv
  /nix/store/8mkn765g4rd269ip643bjwlvcjqcg5a0-oraclejdk-8u201.drv
these paths will be fetched (3.35 MiB download, 9.59 MiB unpacked):
  /nix/store/0f4g1jzgpnqiri5s6qj6fidaszlp832i-hook
  /nix/store/pafkzdw13k8zkq3gj7llc27v10f9lbxh-libav-0.8.21
  /nix/store/pdma1pf560r47dsydx2snk5yrvj69di3-hook
  /nix/store/pk5is5y844n0q66d4fnnr3757q45pjk7-libav-0.8.21-bin
  /nix/store/xriv1ml4583hrw6128l9s1fls6akbifw-libXp-1.0.3
copying path '/nix/store/0f4g1jzgpnqiri5s6qj6fidaszlp832i-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/xriv1ml4583hrw6128l9s1fls6akbifw-libXp-1.0.3' from 'https://cache.nixos.org'...
copying path '/nix/store/pafkzdw13k8zkq3gj7llc27v10f9lbxh-libav-0.8.21' from 'https://cache.nixos.org'...
copying path '/nix/store/pdma1pf560r47dsydx2snk5yrvj69di3-hook' from 'https://cache.nixos.org'...
building '/nix/store/lqzrm5bg1dgcjbmrrfwqh13na8xihr58-jdk-8u201-linux-x64.tar.gz.drv'...

trying http://download.oracle.com/otn-pub/java/jdk/8u201-b09/42970487e3af4f5aa5bca3f542482c60/jdk-8u201-linux-x64.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
copying path '/nix/store/pk5is5y844n0q66d4fnnr3757q45pjk7-libav-0.8.21-bin' from 'https://cache.nixos.org'...
100   531  100   531    0     0    708      0 --:--:-- --:--:-- --:--:--  1301
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:--  0:00:04 --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download jdk-8u201-linux-x64.tar.gz from any mirror
builder for '/nix/store/lqzrm5bg1dgcjbmrrfwqh13na8xihr58-jdk-8u201-linux-x64.tar.gz.drv' failed with exit code 1
cannot build derivation '/nix/store/8mkn765g4rd269ip643bjwlvcjqcg5a0-oraclejdk-8u201.drv': 1 dependencies couldn't be built
error: build of '/nix/store/8mkn765g4rd269ip643bjwlvcjqcg5a0-oraclejdk-8u201.drv' failed
```
