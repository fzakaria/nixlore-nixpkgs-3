From: "butterflya" <butterflya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Kill SSL_CERT_FILE (aka fix openssl/curl config)
Date: Wed, 13 Jul 2016 09:54:08 +0000
Message-ID: <12748.c232310306@nixpkgs.nixlore.dev>
In-Reply-To: <12748@nixpkgs.nixlore.dev>
References: <12748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12748#issuecomment-232310306
X-GitHub-Login: butterflya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ddclient also suffers from this problem with `ssl = true`:

```
verify failed SSL connect attempt failed error:14090086:SSL routines:ssl3_get_server_certificate:certificate verify failed
```
