From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox Nightly 40.0.2 segmentation errors
Date: Thu, 20 Aug 2015 14:11:37 +0000
Message-ID: <9368.c133024392@nixpkgs.nixlore.dev>
In-Reply-To: <9368@nixpkgs.nixlore.dev>
References: <9368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9368#issuecomment-133024392
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also found this error in systemds journal:

```
Aug 18 06:54:21 y510p kernel: Chrome_ChildThr[1757]: segfault at 0 ip 0000000000407db4 sp 00007f7a80f8d570 error 6 in plugin-container[400000+3a000]
```
