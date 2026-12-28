From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.docling-slim: 2.145.0 -> 2.159.1
Date: Mon, 28 Dec 2026 20:34:48 +0000
Message-ID: <605155.c8163500767@nixpkgs.nixlore.dev>
In-Reply-To: <605155@nixpkgs.nixlore.dev>
References: <605155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605155#issuecomment-8163500767
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228203448.szIO6PZEEa5zVtZlAoG481rQieQRPzqp9UHiimPSqN0@z>

seems like I need another pass. 

```
--------- Report for 'x86_64-linux' ---------
7 packages failed to build:
python314Packages.deepsearch-toolkit python314Packages.docling-slim python314Packages.docling-jobkit docling python314Packages.docling-mcp python314Packages.llama-index-readers-docling docling-serve

5 packages built:
python314Packages.doclang python315Packages.doclang python314Packages.docling-core python314Packages.docling-parse python314Packages.llama-index-node-parser-docling
```

fixing those
