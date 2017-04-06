From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg21: 2.1.19 -> 2.1.20
Date: Thu, 06 Apr 2017 12:10:17 +0000
Message-ID: <24649.c292154496@nixpkgs.nixlore.dev>
In-Reply-To: <24649@nixpkgs.nixlore.dev>
References: <24649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24649#issuecomment-292154496
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmmmmmm, `libiconv` is a build input...

Also, I would think it may have to do with all the messages about "No space left on device"
```
./configure: line 12191: cannot create temp file for here-document: No space left on device
```
