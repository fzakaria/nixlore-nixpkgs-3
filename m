From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go: remove ssl certs patches
Date: Sat, 20 Feb 2016 01:15:42 +0000
Message-ID: <13144.c186473504@nixpkgs.nixlore.dev>
In-Reply-To: <13144@nixpkgs.nixlore.dev>
References: <13144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13144#issuecomment-186473504
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compiled `gitAndTools.hub` and it works as expected.

```
$ hub ci-status
pending
$ SSL_CERT_FILE=$PWD/README.md hub ci-status
Get https://api.github.com/repos/NixOS/nixpkgs/commits/f5def5897ae51c80ea4b857332225bd4ab08b01a/status: x509: certificate signed by unknown authority
```
