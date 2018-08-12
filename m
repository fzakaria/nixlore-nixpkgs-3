From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vips: 8.6.4 -> 8.6.5
Date: Sun, 12 Aug 2018 23:47:57 +0000
Message-ID: <44683.c412380020@nixpkgs.nixlore.dev>
In-Reply-To: <44683@nixpkgs.nixlore.dev>
References: <44683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44683#issuecomment-412380020
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Locally built `-A nip2 -A vips -A photoflow`:

```
lrwxrwxrwx 1 samuel users 54 Aug 12 19:42 result -> /nix/store/ilark42lyv55zs3v6xwqqlbc9d4dsw1s-nip2-8.3.0
lrwxrwxrwx 1 samuel users 54 Aug 12 19:42 result-2 -> /nix/store/zaagagyldvgr2hwkh4x0d3lhz7klblx3-vips-8.6.5
lrwxrwxrwx 1 samuel users 73 Aug 12 19:42 result-3 -> /nix/store/rmi48j2v4znpm7nhlzymbzb4fm83azdz-photoflow-unstable-2018-03-06
```

 * * *

Current failure as reported is `LLVM ERROR: IO failure on output stream: No space left on device`

Let's spin it again.

@GrahamcOfBorg build nip2 vips photoflow
