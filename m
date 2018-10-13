From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnscrypt-proxy2: 2.0.15 -> 2.0.17, add NixOS module
Date: Sat, 13 Oct 2018 09:08:08 +0000
Message-ID: <48289.c429524562@nixpkgs.nixlore.dev>
In-Reply-To: <48289@nixpkgs.nixlore.dev>
References: <48289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48289#issuecomment-429524562
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I currently see the the following errors on startup:

```
Oct 13 10:05:18 turingmachine dnscrypt-proxy[17383]: [2018-10-13 10:05:18] [WARNING] /nix/store/public-resolvers.md: open sf-tvatsszk7d7bpj5c.tmp: read-only file system
Oct 13 10:05:18 turingmachine dnscrypt-proxy[17383]: [2018-10-13 10:05:18] [WARNING] /nix/store/public-resolvers.md.minisig: open sf-avhbndvzjjmf2siu.tmp: read-only file system
```

Can dnscrypt-proxy be configured to store its data in /var/lib/dnscrypt for example?
