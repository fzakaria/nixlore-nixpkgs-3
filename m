From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.2.28 -> 6.0.6
Date: Fri, 01 Feb 2019 02:52:45 +0000
Message-ID: <53120.c459587013@nixpkgs.nixlore.dev>
In-Reply-To: <53120@nixpkgs.nixlore.dev>
References: <53120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53120#issuecomment-459587013
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested this PR on my machine, after upgrading to `6.0.4` https://github.com/bendlas/nixpkgs/commit/1a73f8b307f5db56bd4cd753454f32337034e2db

It doesn't seem to find its extension pack (installed in libexec due to a non-hardened build)

It does work on linux 4.20, though, which is an improvement over vbox 5 ;)
