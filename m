From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme: nginx is required to serve challenge, but does not start without certs
Date: Fri, 11 Mar 2016 22:04:12 +0000
Message-ID: <12655.c195571064@nixpkgs.nixlore.dev>
In-Reply-To: <12655@nixpkgs.nixlore.dev>
References: <12655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12655#issuecomment-195571064
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a prototype but acme complaints:

```
Mar 11 22:01:47 eiger acme-hydra.snabb.co-start[27185]: 2016-03-11 22:01:47,682:DEBUG:simp_le:1198: Existing SANs: []
Mar 11 22:01:47 eiger acme-hydra.snabb.co-start[27185]: 2016-03-11 22:01:47,682:ERROR:simp_le:257: Existing () and requested (hydra.snabb.co) SANs mismatch
Mar 11 22:01:47 eiger acme-hydra.snabb.co-start[27185]: Backup and remove existing cert if you want to proceed
```
