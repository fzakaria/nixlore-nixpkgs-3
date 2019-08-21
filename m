From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xen: 4.8.3 -> 4.8.5, unbreak
Date: Wed, 21 Aug 2019 15:43:25 +0000
Message-ID: <67119.c523517014@nixpkgs.nixlore.dev>
In-Reply-To: <67119@nixpkgs.nixlore.dev>
References: <67119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67119#issuecomment-523517014
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be due to various lines like 
```
fatal: invalid refspec '+refs/tags/v1.4.0^{}'
```
