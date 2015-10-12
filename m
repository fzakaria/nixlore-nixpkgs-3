From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl-1.0.1p: can't apply darwin-arch.patch
Date: Mon, 12 Oct 2015 12:11:38 +0000
Message-ID: <10269.c147378270@nixpkgs.nixlore.dev>
In-Reply-To: <10269@nixpkgs.nixlore.dev>
References: <10269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10269#issuecomment-147378270
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i can download a binary now on unstable channel.

```
$ nix-channel --list
nixpkgs https://nixos.org/channels/nixpkgs-unstable
$ nix-env -i openssl-1.0.1p
installing ‘openssl-1.0.1p’
these paths will be fetched (0.95 MiB download, 1.27 MiB unpacked):
  /nix/store/8m9gany2pw1n7cxml39p50qspnd2qmif-openssl-1.0.1p-man
fetching path ‘/nix/store/8m9gany2pw1n7cxml39p50qspnd2qmif-openssl-1.0.1p-man’...

*** Downloading ‘https://cache.nixos.org/nar/0b1i48na8zqlq0bjizk5hzfx16iz31pz0lfzmzppmp48lv411xmz.nar.xz’ to ‘/nix/store/8m9gany2pw1n7cxml39p50qspnd2qmif-openssl-1.0.1p-man’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  977k  100  977k    0     0   272k      0  0:00:03  0:00:03 --:--:--  272k

building path(s) ‘/nix/store/ad085z55fpazvza6ka5a4kjfhlic790i-user-environment’
created 134 symlinks in user environment
```
