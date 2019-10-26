From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: Fix Windows cross compilation
Date: Sat, 26 Oct 2019 07:39:23 +0000
Message-ID: <68398.c546579318@nixpkgs.nixlore.dev>
In-Reply-To: <68398@nixpkgs.nixlore.dev>
References: <68398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68398#issuecomment-546579318
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried just skipping the `substituteInPlace` in place, and things seemed fine. I'll just merge this for now, and try that on staging.
