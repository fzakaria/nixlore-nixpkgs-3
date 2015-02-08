From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] impressive: 0.10.3 -> 0.10.5
Date: Sun, 08 Feb 2015 14:41:05 +0000
Message-ID: <6228.c73413499@nixpkgs.nixlore.dev>
In-Reply-To: <6228@nixpkgs.nixlore.dev>
References: <6228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6228#issuecomment-73413499
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't work either, with a similar error:

```
Oops! Cannot load necessary modules: ('Unable to load OpenGL library', 'libGL.so: cannot open shared object file: No such file or directory', 'libGL.so', 'libGL.so')
```

I figured it was due to my running a non-NixOS system, but it seems I was wrong.
