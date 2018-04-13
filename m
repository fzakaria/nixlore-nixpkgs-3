From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add mopidy-mpris
Date: Fri, 13 Apr 2018 08:06:36 +0000
Message-ID: <38842.c381058108@nixpkgs.nixlore.dev>
In-Reply-To: <38842@nixpkgs.nixlore.dev>
References: <38842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38842#issuecomment-381058108
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can simply add it there, and do
```
nixos-rebuild test -I nixpkgs=path/to/your/local/nixpkgs
```
