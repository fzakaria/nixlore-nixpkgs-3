From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] manual.configuration.userManagement: mkpasswd
Date: Sat, 28 Sep 2019 10:40:40 +0000
Message-ID: <67742.c536174779@nixpkgs.nixlore.dev>
In-Reply-To: <67742@nixpkgs.nixlore.dev>
References: <67742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67742#issuecomment-536174779
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The equivalant command for nix run is following:
```
nix run nixpkgs.mkpasswd -c mkpasswd -m sha-512
```
