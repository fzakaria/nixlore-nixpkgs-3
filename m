From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [18.09] gollum, jekyll (security backports)
Date: Thu, 04 Oct 2018 19:50:04 +0000
Message-ID: <47884.c427147146@nixpkgs.nixlore.dev>
In-Reply-To: <47884@nixpkgs.nixlore.dev>
References: <47884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47884#issuecomment-427147146
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reason for the failure:
```
warning: unable to download 'https://cache.nixos.org/nar/19n3jvn8ya10p01lm2i4nlzi635509mw2sv6q0vh2zn6i6zc5rm1.nar.xz': HTTP error 503; retrying in 345 ms
error 7 while decompressing xz file
```
