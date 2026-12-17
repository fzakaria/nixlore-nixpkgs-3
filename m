From: "PapayaJackal" <PapayaJackal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.cgi: 4.59 -> 5.02
Date: Thu, 17 Dec 2026 20:33:16 +0000
Message-ID: <588958.c7820055226@nixpkgs.nixlore.dev>
In-Reply-To: <588958@nixpkgs.nixlore.dev>
References: <588958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588958#issuecomment-7820055226
X-GitHub-Login: PapayaJackal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stigtsp yes, it's not "exploitable on its own", however, perl is an incredible programming language in which passing an untainted string as a filename into open() gets you arbitrary code execution
