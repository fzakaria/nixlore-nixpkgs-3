From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmapshack: 1.12.3 -> 1.13.0
Date: Thu, 27 Jun 2019 22:13:09 +0000
Message-ID: <63830.c506530411@nixpkgs.nixlore.dev>
In-Reply-To: <63830@nixpkgs.nixlore.dev>
References: <63830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63830#issuecomment-506530411
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like there's mismatch of the patch hash values now.

```sh
$ nix-prefetch-url https://bitbucket.org/maproom/qmapshack/raw/d0b1b595578a83fda981ccc1ff24166fa636ba1d/FindPROJ4.patch
[0.0 MiB DL]
path is '/nix/store/ihfqdjz7in3zk9xigfi1ahk12bhj3nmy-FindPROJ4.patch'
0vflc2rd17d6fwixah6xjpzm0a2nnn7qxi7cizm40mjfjwhlrwv4
$ nix-prefetch-url https://bitbucket.org/maproom/qmapshack/raw/d0b1b595578a83fda981ccc1ff24166fa636ba1d/FindQuaZip5.patch
[0.0 MiB DL]
path is '/nix/store/rds4iw1cd74l26964060a23gjyb0wvb1-FindQuaZip5.patch'
0wbh76zgk1ifx3dmjg7kq96krg53pvp2w3pv1gx721v3d9biw4jr
```
