From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: skip flaky os/exec TestExtraFiles
Date: Sun, 16 Sep 2018 09:02:54 +0000
Message-ID: <46706.c421727795@nixpkgs.nixlore.dev>
In-Reply-To: <46706@nixpkgs.nixlore.dev>
References: <46706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46706#issuecomment-421727795
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46706&attempt_id=e1b16b38-fd73-442b-92fc-e2078acb8842)

Attempted: pkgsi686Linux.go_1_11

Partial log (click to expand)
```
copying path '/nix/store/01h7z9mwx1vzqkj8vywab7j3xx2zfpmj-python2.7-urllib3-1.23' from 'https://cache.nixos.org'...
copying path '/nix/store/yx83j4fjnky2am82dfxq2c00l1xczw6b-bazaar-2.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/dx68h4fsy7izfgbwxxb3pmf5pmkjy5n3-python2.7-dulwich-0.19.6' from 'https://cache.nixos.org'...
copying path '/nix/store/jx05xvfdzd0mkrc6lvwbc0qbxpmhgyma-gcc-wrapper-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/fdp0k6v6vg40ask33mdvpws660vcjmcz-go-1.4-bootstrap-20161024' from 'https://cache.nixos.org'...
copying path '/nix/store/cd0msq9l4xxcl28jfk2kzwfrjkbak8lg-python2.7-hg-git-0.8.11' from 'https://cache.nixos.org'...
copying path '/nix/store/p966ww1qiv0zyhnh92dlv95s9jx0593v-mercurial-4.7.1' from 'https://cache.nixos.org'...
copying path '/nix/store/5bd9r11dj22g75ajn4dqaz0sfb7k19g6-stdenv-linux' from 'https://cache.nixos.org'...
copying path '/nix/store/wq0jd5l20hli879x6nn3mp2gm8av7d79-go-bootstrap' from 'https://cache.nixos.org'...
error: a 'i686-linux' is required to build '/nix/store/wbd71x6jam6pgrrl5004x8qq0jgs2qvm-go-1.11.drv', but I am a 'aarch64-linux'
```
