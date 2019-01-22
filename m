From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to configure ZFS event daemon
Date: Tue, 22 Jan 2019 07:56:13 +0000
Message-ID: <54435.c456303471@nixpkgs.nixlore.dev>
In-Reply-To: <54435@nixpkgs.nixlore.dev>
References: <54435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54435#issuecomment-456303471
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your quick response :)

Unfortunately the error remains the same:
```nix
environment.etc."zfs/zed.d/zed.rc".text = lib.mkOverride 99 "...";
```
```
...
duplicate entry zfs/zed.d/zed.rc -> /nix/store/9mkizvi55k5dj5k0iikljgbfgqkd8fnw-etc-zed.rc
mismatched duplicate entry  <-> /nix/store/9mkizvi55k5dj5k0iikljgbfgqkd8fnw-etc-zed.rc
...
```
