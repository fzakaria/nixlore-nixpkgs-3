From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel: shrink output size / closure
Date: Thu, 02 Apr 2020 05:59:40 +0000
Message-ID: <43813.c607638008@nixpkgs.nixlore.dev>
In-Reply-To: <43813@nixpkgs.nixlore.dev>
References: <43813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43813#issuecomment-607638008
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macOS:

```
> du -shc (nix-store -qR /nix/store/mp9jsqihzpb80qajkrqi3vwp6xkhj1j2-bazel-2.1.0)
1.7G	total
```

```
 11M	/nix/store/c9wjlsjx1xkbljsvk90npmj76phnvch9-binutils-2.31.1
 20M	/nix/store/42svdgwl6zqyzgsqbfmw9rh7bssyms0a-Libsystem-osx-10.12.6
 25M	/nix/store/mp9jsqihzpb80qajkrqi3vwp6xkhj1j2-bazel-2.1.0
 44M	/nix/store/4zlj6xw1bi4048axk5hxkbc3xph0v5hi-java_tools_javac11_darwin-v7.0.zip
 53M	/nix/store/8lkm3zd71xavhrpskd2iwmw1a8hkhnja-python-2.7.17
 60M	/nix/store/4m82hrq0xgi67j1wj53sr0bl2c0lf5av-llvm-7.1.0-lib
 63M	/nix/store/1s66apwyh9ia021xigf19bvjw7krhqxf-python3-3.7.6
 65M	/nix/store/ry2q6pf7acs19n4vlmh7203qs5237cs8-remote_java_tools_darwin
 71M	/nix/store/h6kwdhhsc15dg2xc9kin834wiv2zc6vb-clang-6.0.1-lib
 85M	/nix/store/kal84pakd6g3wl5l7ws125m1al7sc5pv-bazel-deps
130M	/nix/store/6559s991g16wqhj6kyfa2am0qyy0p09s-llvm-7.1.0
175M	/nix/store/0fjmxmjsf2d8agqqwwa2ihrr7vrq0czr-gcc-9.2.0
309M	/nix/store/6hrbn46g3wwjsdgs8nhvn0cyd9d3rzyv-zulu11.2.3-jdk11.0.1
499M	/nix/store/cr2m6byfa10hlih556ksli7mj3y15i6h-clang-6.0.1
```
