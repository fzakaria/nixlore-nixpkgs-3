From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Cjdns module enhancments
Date: Wed, 26 Oct 2016 02:58:25 +0000
Message-ID: <19875.c256237040@nixpkgs.nixlore.dev>
In-Reply-To: <19875@nixpkgs.nixlore.dev>
References: <19875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19875#issuecomment-256237040
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, definitely too late for me :sleeping: . I'm still trying to figure out where `x.key` and `x.host` come from in 

```
           "echo $(${pkgs.cjdns}/bin/publictoip6 ${x.key}) ${x.host}")
```
