From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setuid-wrappers: Update wrapper dir atomically.
Date: Wed, 31 Aug 2016 14:14:08 +0000
Message-ID: <18156.c243777431@nixpkgs.nixlore.dev>
In-Reply-To: <18156@nixpkgs.nixlore.dev>
References: <18156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18156#issuecomment-243777431
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without:

```
[root@dummy:~]# ls /var/setuid*
setuid-wrappers.2DF8dF0aTv  setuid-wrappers.Pt01NyPpjG  setuid-wrappers.vaeo8U1fcw
```
