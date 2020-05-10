From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sdrangel broken
Date: Sun, 10 May 2020 19:51:37 +0000
Message-ID: <87511.c626380257@nixpkgs.nixlore.dev>
In-Reply-To: <87511@nixpkgs.nixlore.dev>
References: <87511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87511#issuecomment-626380257
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see the following in the build logs:

```
-- Use SSE2 SIMD instructions
-- Use SSSE3 SIMD instructions
-- Use SSE 4.1 SIMD instructions
-- Use SSE 4.2 SIMD instructions
-- Use AVX SIMD instructions
```

@lukegb can you find this section in the build log and post it too? (You don't have to rebuild the whole package - this is printed at the beginning of the build)
