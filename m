From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swt: 4.5 -> 4.14
Date: Tue, 25 Feb 2020 04:18:22 +0000
Message-ID: <75609.c590675235@nixpkgs.nixlore.dev>
In-Reply-To: <75609@nixpkgs.nixlore.dev>
References: <75609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75609#issuecomment-590675235
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this with nix-review:

```
6 package built:
areca azureus ipscan swt tuxguitar vuze
```

However this does not fix #76168 for me, and it does not seem like the swt package is used in any way by JDK or Eclipse.
