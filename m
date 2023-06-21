From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.phpfpm.pools.<name>.phpEnv` values are not quoted
Date: Wed, 21 Jun 2023 21:06:18 +0000
Message-ID: <79469.c1601677524@nixpkgs.nixlore.dev>
In-Reply-To: <79469@nixpkgs.nixlore.dev>
References: <79469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79469#issuecomment-1601677524
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Un-staling since I hit this problem again today.

true/false values are a problem as mentioned in the initial comment from this issue, but also other values such as "^".

```
Jun 21 22:44:11 chaos php-fpm[1877493]: PHP:  syntax error, unexpected '^' in Unknown on line 1
```
