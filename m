From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document usage and purpose of (propagated)nativeBuildInputs in nixpkgs manual
Date: Sun, 09 Oct 2016 10:40:32 +0000
Message-ID: <1915.c252478918@nixpkgs.nixlore.dev>
In-Reply-To: <1915@nixpkgs.nixlore.dev>
References: <1915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1915#issuecomment-252478918
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's used for determining what packages are compiled natively when cross compiling. Everything else in buildInputs is cross compiled.
