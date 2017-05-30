From: "zetok" <zetok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i2pd service fails to start
Date: Tue, 30 May 2017 16:37:01 +0000
Message-ID: <26177.c304935841@nixpkgs.nixlore.dev>
In-Reply-To: <26177@nixpkgs.nixlore.dev>
References: <26177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26177#issuecomment-304935841
X-GitHub-Login: zetok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edwtjo 
```
grep avx -c /proc/cpuinfo
0
```

It's the QEMU's `-cpu kvm64`
