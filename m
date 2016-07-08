From: "cheecheeo" <cheecheeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Autojump fails "undefined symbol: _PyCodecInfo_GetIncrementalEncoder"
Date: Fri, 08 Jul 2016 19:16:26 +0000
Message-ID: <16790.c231448696@nixpkgs.nixlore.dev>
In-Reply-To: <16790@nixpkgs.nixlore.dev>
References: <16790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16790#issuecomment-231448696
X-GitHub-Login: cheecheeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
sh-4.3$ strace /nix/store/dr4sm5yc6wxddbdwvy59439p51fqyb4g-autojump-22.2.4/bin/autojump --help > /tmp/autojump.log 2>&1
```

http://lpaste.net/906162237448650752
