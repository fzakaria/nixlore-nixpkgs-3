From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 26.0.0 -> 27.0.0
Date: Sat, 13 Oct 2018 16:07:33 +0000
Message-ID: <47762.c429553634@nixpkgs.nixlore.dev>
In-Reply-To: <47762@nixpkgs.nixlore.dev>
References: <47762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47762#issuecomment-429553634
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds and runs on my side on NixOS 18.09 (both with or without GUI)

```shell
Result in /tmp/nox-review-6rov1msv
total 8
lrwxrwxrwx 1 demo users 61 13 oct.  17:45 result -> /nix/store/nyw3vq8am3fgf2wlz9bgsnpvz6vhxm84-mkvtoolnix-27.0.0
lrwxrwxrwx 1 demo users 61 13 oct.  17:45 result-2 -> /nix/store/iik04cgi3w1fqnw6nky6gdcfzhsr0645-mkvtoolnix-27.0.0

$ /tmp/nox-review-6rov1msv/result/bin/mkvtoolnix-gui --version
mkvtoolnix-gui v27.0.0 ('Metropolis') 64-bit

$ /tmp/nox-review-6rov1msv/result-2/bin/mkvinfo --version
mkvinfo v27.0.0 ('Metropolis') 64-bit
```
