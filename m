From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lame: prevent build failure from using outdated symbol list
Date: Sat, 04 Nov 2017 14:18:45 +0000
Message-ID: <31174.r74256351@nixpkgs.nixlore.dev>
In-Reply-To: <31174@nixpkgs.nixlore.dev>
References: <31174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31174#pullrequestreview-74256351
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

For system: x86_64-darwin

```
Moving /nix/store/cp8861rlnnmhvvw8prf5wjh9ygxlira8-ffmpeg-3.4/share/ffmpeg/examples to /nix/store/m2pxrxnrb2kd0092zcv4b17s4d0a5ns5-ffmpeg-3.4-doc/share/ffmpeg/examples
rmdir: failed to remove '/nix/store/cp8861rlnnmhvvw8prf5wjh9ygxlira8-ffmpeg-3.4/share/ffmpeg': Directory not empty
copying 5 paths...
copying path '/nix/store/6j5ji2814j7ka1qyxa99a2kzxlwb3hw9-ffmpeg-3.4-man'...
copying path '/nix/store/cp8861rlnnmhvvw8prf5wjh9ygxlira8-ffmpeg-3.4'...
copying path '/nix/store/m2pxrxnrb2kd0092zcv4b17s4d0a5ns5-ffmpeg-3.4-doc'...
copying path '/nix/store/gy804jk276j3bk0isjxwq7dw5py5lz76-ffmpeg-3.4-bin'...
copying path '/nix/store/hy7if975y77my4i952z8vkbx63z5m4kk-ffmpeg-3.4-dev'...
/nix/store/djx6azq355mc0669cimcqqjd6nngic8d-lame-3.100
/nix/store/gy804jk276j3bk0isjxwq7dw5py5lz76-ffmpeg-3.4-bin
```

Reviewed-by: GrahamcOfBorg <GrahamcOfBorg@users.noreply.github.com>
