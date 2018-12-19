From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Major tesseract improvements
Date: Wed, 19 Dec 2018 14:14:28 +0000
Message-ID: <52379.c448610218@nixpkgs.nixlore.dev>
In-Reply-To: <52379@nixpkgs.nixlore.dev>
References: <52379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52379#issuecomment-448610218
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, nice screwup. Tesseract 4 expects a different `TESSDATA_PREFIX` format than version 3, that's why the chromium test fails.
I'll be back in an hour, then I'll fix it.
