From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to load driver: nouveau_dri.so
Date: Tue, 21 Oct 2014 08:25:41 +0000
Message-ID: <4606.c59894561@nixpkgs.nixlore.dev>
In-Reply-To: <4606@nixpkgs.nixlore.dev>
References: <4606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4606#issuecomment-59894561
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for answering.

`libffi5` is installed in my system (I updated the end of my issue about this).

So basically the last message is saying that `libffi.so.5` cannot be found?

```
 ldd /run/opengl-driver/lib/dri/nouveau_dri.so
        ...
    libffi.so.5 => /usr/lib/x86_64-linux-gnu/libffi.so.5 (0x00007f849a6ad000)
        ...
```

And the targeted file exists, so I don't really understand the error…

I understand this is not easy to make OpenGL application work in this context, and `cool-old-term` is not mission critical to me, so I let you close if you see nothing else I can try to fix this.
