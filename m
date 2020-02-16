From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hover: init at 0.43.0
Date: Sun, 16 Feb 2020 00:23:17 +0000
Message-ID: <80075.r359373148@nixpkgs.nixlore.dev>
In-Reply-To: <80075@nixpkgs.nixlore.dev>
References: <80075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80075#pullrequestreview-359373148
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

im going out on a limb, and say the zip wasn't meant to support a mac scenario:
```
Archive:  /nix/store/77xjx6rilnil2c9vh8rgbard1ry924mf-libflutter_engine.zip
  inflating: FlutterEmbedder.framework.zip
mv: cannot stat 'libflutter_engine.dylib': No such file or directory
```
