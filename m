From: "paluh" <paluh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imgproxy: init at 2.8.1
Date: Fri, 10 Jan 2020 22:54:22 +0000
Message-ID: <77469.c573237544@nixpkgs.nixlore.dev>
In-Reply-To: <77469@nixpkgs.nixlore.dev>
References: <77469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77469#issuecomment-573237544
X-GitHub-Login: paluh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, my go-package-fu is a bit rusty (...)

No problem. I've removed `goPackagePath` but `modSha256` seems to be required (test build failes with `(..)called without required argument 'modSha256'). I've moved it as you suggested just below `src`.
