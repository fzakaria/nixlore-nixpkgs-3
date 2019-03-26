From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kodiPlain.aarch64-linux failing to build on aarch64 on master and release-18.09
Date: Tue, 26 Mar 2019 22:05:37 +0000
Message-ID: <57733.c476871439@nixpkgs.nixlore.dev>
In-Reply-To: <57733@nixpkgs.nixlore.dev>
References: <57733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57733#issuecomment-476871439
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/57750 has been merged to master, and now kodiPlain.aarch64-linux is building ( https://i.imgur.com/l8v9d7k.png ). Woo!

```
-- Found FreeType: /nix/store/ys7dzg01swqh04bw8786s17hr1lw08zf-freetype-2.9.1/lib/libfreetype.so (found version "22.1.16")
```

Let's get this in 18.09 and 19.03
