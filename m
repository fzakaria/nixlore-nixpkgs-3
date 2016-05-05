From: "laktak" <laktak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cargo from nix "Failed to resolve address for https"
Date: Thu, 05 May 2016 20:49:10 +0000
Message-ID: <15232.c217274304@nixpkgs.nixlore.dev>
In-Reply-To: <15232@nixpkgs.nixlore.dev>
References: <15232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15232#issuecomment-217274304
X-GitHub-Login: laktak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess:

```
ls $SSL_CERT_FILE -l -h
-rw-r--r-- 1 spark staff 247K Jan  1  1970 /Users/laktak/.nix-profile/etc/ssl/certs/ca-bundle.crt
```
