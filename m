From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox Nightly 40.0.2 segmentation errors
Date: Thu, 20 Aug 2015 13:19:51 +0000
Message-ID: <9368.c133004838@nixpkgs.nixlore.dev>
In-Reply-To: <9368@nixpkgs.nixlore.dev>
References: <9368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9368#issuecomment-133004838
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The systemd journal shows:

```
Aug 19 20:06:09 mandark kernel: Chrome_ChildThr[3411]: segfault at 0 ip 0000000000407db4 sp 00007f8b6078d570 error 6 in plugin-container[400000+3a000]
```

It's odd that a crash in plugin-container brings down Firefox...
