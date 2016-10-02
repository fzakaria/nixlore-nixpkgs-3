From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: workaround CVE-2016-2779
Date: Sun, 02 Oct 2016 22:52:57 +0000
Message-ID: <19175.c251001894@nixpkgs.nixlore.dev>
In-Reply-To: <19175@nixpkgs.nixlore.dev>
References: <19175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19175#issuecomment-251001894
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't build here, hash mismatch:

```
output path ‘/nix/store/cijxbvqli3llzkkgx8xvwmgg327mxnq7-?id=8e4925016875c6a4f2ab4f833ba66f0fc57396a2’ has sha256 hash ‘0kmigkq4s1b1ijrq8vcg2a5cw4qnm065m7cb1jn1q1f4x99ycy60’ when ‘1ykwy1l7x8nnmfmyzxi4fsb6gwbgclyc90pr257m9lc9k96sicax’ was expected
```
