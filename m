From: "yipengsun" <yipengsun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ROOT 6.18.04 requires clang++?
Date: Tue, 24 Dec 2019 07:15:24 +0000
Message-ID: <76365.c568677788@nixpkgs.nixlore.dev>
In-Reply-To: <76365@nixpkgs.nixlore.dev>
References: <76365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76365#issuecomment-568677788
X-GitHub-Login: yipengsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ROOT` is compiled by `clang++` on macOS:

```
$ root-config --cxx
clang++
```

Should I just uninstall `gcc` and install `clang`? I guess `clang` is the recommended compiler on macOS?
