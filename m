From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hping: broken on darwin
Date: Fri, 16 Sep 2016 08:04:37 +0000
Message-ID: <18632.c247542096@nixpkgs.nixlore.dev>
In-Reply-To: <18632@nixpkgs.nixlore.dev>
References: <18632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18632#issuecomment-247542096
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably do instead:

```
meta.broken = stdenv.isDarwin;
```
