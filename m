From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel: shrink output size / closure
Date: Tue, 12 Nov 2019 13:38:45 +0000
Message-ID: <43813.c552896833@nixpkgs.nixlore.dev>
In-Reply-To: <43813@nixpkgs.nixlore.dev>
References: <43813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43813#issuecomment-552896833
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
du -sch $(nix-store -qR /nix/store/8r49ijzjpc096ixzwk62vykr1h9rranq-bazel-0.15.1)
1.5G	total
```

```
13M	/nix/store/msvdi3zrfdxah6arc1gahi9m2rv9qdci-glib-2.62.1
22M	/nix/store/rxn6ai6xbsp2qzims27s8mwx700ywkg8-ffmpeg-3.4.6
25M	/nix/store/xclhhlajs3ylzp40hlyrchk6z4vjvc38-spidermonkey-60.9.0
26M	/nix/store/zq8qbl2hp3vvcbc5hf9gisvj5y0kg9qj-bazel-1.1.0
28M	/nix/store/pa29pw2k0kzwr8d60xndmaih2wx5i0xl-gtk+-2.24.32
29M	/nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.27
33M	/nix/store/713z2dlgbi0nspi5hyl6hbf0m2kr7li3-icu4c-64.2
33M	/nix/store/cg0k49h66nkdqx6ccwnqr0i4q0fnfznc-binutils-2.31.1
36M	/nix/store/a6jdq1g4ly7s2rwxyiywmkccdq92i4v4-gtk+3-3.24.12
40M	/nix/store/ndh6jr1hv1iwqmdi6gzm2bj0m1fq8bv5-bazel-deps
46M	/nix/store/jwjgz37zw6spgjhg92m9cbkv98vjfywk-java_tools_javac11_linux-v6.1.zip
48M	/nix/store/bzf8x5kpv3x4qi09xq2grnvccakvy7gz-python-2.7.17
54M	/nix/store/zdh16dcvjw99ybam59zd2ijb6bx138j0-python3-3.7.5
65M	/nix/store/mhxqp4fabz9yq6wh20pz9ngc9mlfk35c-remote_java_tools_linux
137M	/nix/store/yvzq185jfr4vj74a9h4ap4dj4nnqbx7l-gcc-8.3.0
674M	/nix/store/g6rf6bf1wv9jkbnz4lv33givkgaz06j0-openjdk-11.0.4-ga
```
