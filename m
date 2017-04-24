From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Basic Darwin->Darwin cross support
Date: Mon, 24 Apr 2017 22:05:18 +0000
Message-ID: <25047.c296835340@nixpkgs.nixlore.dev>
In-Reply-To: <25047@nixpkgs.nixlore.dev>
References: <25047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25047#issuecomment-296835340
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Split out https://github.com/NixOS/nixpkgs/pull/25194, which redefines `stdenv.cross` and replaces a few gcc-related uses invalidated by the new definition. *edit* merged.
