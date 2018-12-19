From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Major tesseract improvements
Date: Wed, 19 Dec 2018 14:07:43 +0000
Message-ID: <52379.c448608098@nixpkgs.nixlore.dev>
In-Reply-To: <52379@nixpkgs.nixlore.dev>
References: <52379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52379#issuecomment-448608098
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, you mean the game engine :smile: 
```
inherit (callPackage ../applications/graphics/tesseract {})
    tesseract3
    tesseract4;
tesseract = tesseract3;
```
That's fine, too, I'll add it.
