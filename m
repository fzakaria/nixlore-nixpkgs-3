From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.spacy_models: update all models to version 2.0.0
Date: Fri, 07 Sep 2018 06:59:36 +0000
Message-ID: <46182.c419342765@nixpkgs.nixlore.dev>
In-Reply-To: <46182@nixpkgs.nixlore.dev>
References: <46182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46182#issuecomment-419342765
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46182&attempt_id=720d56c5-f8fc-4475-943c-0c52458b1bc5)

Attempted: python2Packages.spacy_models.en_core_web_lg, python3Packages.spacy_models.en_core_web_lg

Partial log (click to expand)
```
KeyError: 'model'
builder for '/nix/store/3xj8sci324bcbrkqdicfkk0pz4vkvhj9-python3.6-thinc-6.11.2.drv' failed with exit code 1
cannot build derivation '/nix/store/8p2iwrkhsip703j9gx5ah75q8wjzdsma-python3.6-spacy-2.0.12.drv': 1 dependencies couldn't be built
 66  812M   66  541M    0     0  1743k      0  0:07:57  0:05:18  0:02:39     0
curl: (56) OpenSSL SSL_read: SSL_ERROR_SYSCALL, errno 104
error: cannot download en_core_web_lg-2.0.0.tar.gz from any mirror
builder for '/nix/store/kwf8sa0nil4namigsy5vbi96w0a1mkrn-en_core_web_lg-2.0.0.tar.gz.drv' failed with exit code 1
cannot build derivation '/nix/store/03kpyy7jwm4c2mvyyv5fmdb5p0fh7g1k-python2.7-en_core_web_lg-2.0.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ffn77zzxyawlhpfrr6lsdrnd7vd0xl7k-python3.6-en_core_web_lg-2.0.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/03kpyy7jwm4c2mvyyv5fmdb5p0fh7g1k-python2.7-en_core_web_lg-2.0.0.drv', '/nix/store/ffn77zzxyawlhpfrr6lsdrnd7vd0xl7k-python3.6-en_core_web_lg-2.0.0.drv' failed
```
