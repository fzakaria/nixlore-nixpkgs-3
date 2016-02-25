From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl broken on darwin
Date: Thu, 25 Feb 2016 10:01:51 +0000
Message-ID: <13401.c188701089@nixpkgs.nixlore.dev>
In-Reply-To: <13401@nixpkgs.nixlore.dev>
References: <13401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13401#issuecomment-188701089
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, my bad. Tried again now building the correct version. Works

```
[nix-shell:~/nixpkgs]$ openssl
OpenSSL> version
OpenSSL 1.0.2f  28 Jan 2016
OpenSSL>
───────────
```
