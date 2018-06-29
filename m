From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_libical:_2.0.0_=E2=86=92_3.0.3?=
Date: Fri, 29 Jun 2018 11:06:42 +0000
Message-ID: <42762.c401323135@nixpkgs.nixlore.dev>
In-Reply-To: <42762@nixpkgs.nixlore.dev>
References: <42762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42762#issuecomment-401323135
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closure size:

Before

```
2.8M	/nix/store/djjjrqi8nhnykim7n4s0vmczv2jr566f-libical-2.0.0
5.5M	/nix/store/zbpxgz7i7d866rncpbx1ydkadj5jqf8x-gcc-7.3.0-lib
27M	/nix/store/h0h8g09b87il61ik8dga8rdx3833lrbg-glibc-2.27
35M	total
```

After:

```
56K	/nix/store/6qvgl3gj5b5mapij36nxpbdcy2zx7kq3-libffi-3.2.1
144K	/nix/store/i8pq6i4i2pwjbz7jh3mnv4fvar6095xv-zlib-1.2.11
504K	/nix/store/6ap2x57xzzxfrl8far6yc3dx87xna66m-pcre-8.41
1.2M	/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19
1.6M	/nix/store/599ffwjdzc9dw5v6rrnp54xpgj6hknr1-util-linux-2.32
4.0M	/nix/store/gx8sqs31rjb329ywivfwbmqlj1w4h8wy-libical-3.0.3
4.1M	/nix/store/wb4madkpjlyxlrm12xzjzwr3smidcadx-db-5.3.28
5.5M	/nix/store/zbpxgz7i7d866rncpbx1ydkadj5jqf8x-gcc-7.3.0-lib
13M	/nix/store/14av9582v0ja3ycg594i3j883mzvpfcg-glib-2.56.0
27M	/nix/store/h0h8g09b87il61ik8dga8rdx3833lrbg-glibc-2.27
31M	/nix/store/q11z4q73c6pink7rydmivjs6r3czgk73-icu4c-59.1
87M	total
```

Libicu is needed for some ICal features.
