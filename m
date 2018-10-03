From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] j: 808 -> 807
Date: Wed, 03 Oct 2018 17:49:27 +0000
Message-ID: <47778.c426732340@nixpkgs.nixlore.dev>
In-Reply-To: <47778@nixpkgs.nixlore.dev>
References: <47778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47778#issuecomment-426732340
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
gcc: error: unrecognized command line option '-mavx'
```

That looks like `j` requires x86, just disable it on aarch64 in that case.
