From: "lo1tuma" <lo1tuma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs-10_x: 10.9.0 -> 10.11.0
Date: Fri, 21 Sep 2018 10:29:37 +0000
Message-ID: <47107.c423488151@nixpkgs.nixlore.dev>
In-Reply-To: <47107@nixpkgs.nixlore.dev>
References: <47107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47107#issuecomment-423488151
X-GitHub-Login: lo1tuma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve just build this locally on darwin, the compilation fails, I guess due to the wrong libuv version:

```
error: use of undeclared identifier 'uv_os_setpriority'
```
