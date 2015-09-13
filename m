From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segmentation fault: bzflag and Red Eclipse fail to run on non-NixOS, likely Mesa version mismatch
Date: Sun, 13 Sep 2015 19:21:02 +0000
Message-ID: <9840.c139910460@nixpkgs.nixlore.dev>
In-Reply-To: <9840@nixpkgs.nixlore.dev>
References: <9840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9840#issuecomment-139910460
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks good to me:

```
    /usr/lib64/libXext.so.6 (0x00007f3faec08000)
    /usr/lib64/libxcb.so.1 (0x00007f3fae9e8000)
    /usr/lib64/libXau.so.6 (0x00007f3fae7e0000)
    /usr/lib64/libX11.so.6 (0x00007f3fae4a0000)
```

Is it still segfaulting?
